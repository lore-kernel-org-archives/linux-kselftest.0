Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796357261;
	b=FmC1lAGESQm5X/LHSmIoLA3Eq/GcfN6jZagi3/t2Teux1GzmqKKeQZ8gen4KqfYm6eEL
	 +238twfGhgR5MGWis79f6SqbAhzpry3h2W57VX4GW/bJ0x/m+jdbDvGD02Fzcum8R9wlU
	 OjWYyjAgOz4Gvnm9B6dFFXfXB9BVZDRaOrqNov+uEpIubz3RTa/HcFd/InVkNTZ3lxgPw
	 1Kq60cQZOaw2Z8vmy5SXWwvkd1fg3XvT6uvumBpHSUZarEc59VwP+Uit6/HsBIzIN2IUW
	 fjIDUwZ/V/mCTr/H2Bwb+0WTzImBpkphyxa8oDrG2pbegBzUCzeVyBfoI3DfUNlLkOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796357261;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Content-Type:Date:
	 Message-Id:Cc:Subject:From:To:In-Reply-To:References:
	 Content-Transfer-Encoding:MIME-Version;
	bh=qMnA1J8cIwI+xstOnwLwxdlfuzTcunr7CqPSs7Gjosg=;
	b=gqayVIXFWFwlORPrczEEZPLF67H5WClarpBB/Yz4CnRZw0C+nD94MXYLEfr+O5dogdor
	 r7rguDWHQsSTzYwmkCG1wHId6RLPQbVDzL2ytMjF/DcfL0Lw/CS8CL15UvLft8/VcKKTt
	 xUb5QCu8iH45wGwV/p+5mkALu7WaSD+EXkVFrntkUkI/V3KfCSGO82/kaTXNidRKWLq79
	 SwGfI7J0vMKVms+Cz2Bbc8ebtNbxF4euE9THg+XQrt5n8PToOFiQuBAVA3ucV7g+tjduX
	 HKy3HkToXTeIEFSXFQn1IEcp1aKnBzYrdCB+YaA0/TCDMkBnSab5wRjM1EK5z8s0yUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yXEpLUm2;
	arc=none smtp.remote-ip=209.85.215.169
Received: from mail-pg1-f169.google.com (mail-pg1-f169.google.com [209.85.215.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA97B606A32C
	for <linux-kselftest@vger.kernel.org>; Fri,  4 Dec 2026 04:07:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA97B606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yXEpLUm2
Received: by mail-pg1-f169.google.com with SMTP id 41be03b00d2f7-cde827b7b95so263529a12.0
        for <linux-kselftest@vger.kernel.org>; Thu, 03 Dec 2026 20:07:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796357260; x=1796962060; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qMnA1J8cIwI+xstOnwLwxdlfuzTcunr7CqPSs7Gjosg=;
        b=yXEpLUm211fnJMpnCgjASWbCEVEYhWZyJj8mEhrs7RqeXpu6bpTTJDCZt1IuSM6UYw
         jleLAcBj6LNBi6ljZ3NtvRj9fP8z8DJd/QpcKPnbOywxtslK50n7HYL4bueFclMP5NkM
         z+N32OEmDtnsSdEeyTMredSdNMZOqSbhFzj3bIi12fAKPBlYY7R1+jV08wIZY0p4IKJD
         4hOAUax2NdpiqcFkAgRDynDx5HhYkeRbzJpnvwVKulUr7MyDoVWwFKHlSek+gQFTFrIq
         4mIj6z1IpyfF7aciCdRBuacpH6gY2XkkM8t/lP3v+27JF77aM9k6rl0ZN/LJiHigzgyP
         jX+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796357260; x=1796962060;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qMnA1J8cIwI+xstOnwLwxdlfuzTcunr7CqPSs7Gjosg=;
        b=Wkg7+hNzUxK9oaxgTUVWx7/cKdH6UfuVAz7kGRjly85ZGft+CehBH2/3vfXhiG/lio
         VnvZFaEIOuWQ5cbkIgCZEDd/9YBo5fWjvNqRYLAuAq2oP3CwBnDPH6yQjaP84kPsIrD1
         uDqAjhXFZyPwoA18ujunloTx3d08+peEuS2BXj4PGHhmqR0JPRC0umqpcHjRD3iv+vN/
         cqpWHQD0UfJ3eZZwYjJqbFauXaAcx02nm/cqD1hyhuPTqmZZsFLa15WhxrdD9NPaUSyn
         9brrpEMRGvxPv+Nc8Jn5r5W35bVUApj1+ywblysKxQtINFkQJlG4LqyxWflOWFRWn4jA
         IzNQ==
X-Gm-Message-State: APuU4Z/K1As0Ui8+F6POoO8jgNcNJNLWeluFgSBQjcM9lZQVV+XDwZ4+
	a2noXnzD0fntoriZjQl6KlI4U1Zi6hvsi8jpk/UO6Cl2znAaJz47NgPF
X-Gm-Gg: AZFdTZcjToiKPAbJJh3VjqZ0+mVVf5Pqg+CEKIGkPpX9gbfjMY6XdeyL4qoyHsNpYwf
	rvqqUC/q2X+aaDk2B2Vw2TedxVsEqAg0i2+oDni0/s8R94PVvod5YBuIwU1l4uCCLS/fRpea7Fk
	oIhX6LYEHpXiMOdtCALdvgYWVDopQKCTec3Fa4amDnUh4O4JT0dw8eI09T5BjNSFJgzUnIvrDuu
	9mLko6pOVpD3ahEu27AeeZtGZa1cpE9B1YFpZLowicPW9lS/VFv/ziM06cGiYfx93cKqsqNuwLg
	1p6l6A/0ukdGGL17Dcfyy8SgP2asfJH6f0Bwb9212Kn9luTYo9ngZ7vwA2veIhSlwj3qd+fzhDa
	bzs/bajRfNToDaUMal7fvpqlwy21GIqxG3IkISif/xhJ9zBWyBszKv11ghsV1ES2uQ+SesgqcDj
	jNfroUxrqnSHOELcI+C1wq8pfNOl5oRtSsVXEDESyqLN3COPTPcxsr7kt0Q6h7aQFvSZZ1obI0b
	5+so8V9OLrMuv4t7z8lbPAjFsw0Hwxj5ppXIFzaJuFj+c0x3TaK+6fuxsk9ULLrgHGNMquOO51K
	r6uHmEJO4coDxg8k2xOLaBG9pdhiEU7s48fuWeNtNlIsNyS58d27Ola+QXJWLYa3jd0RS4cO+1Z
	IUSu3IWiJayCKHrDWySzI+gN7s21MabZ+zA==
X-Received: by 2002:a17:90b:580f:b0:3b1:3e7a:6d8e with SMTP id 98e67ed59e1d1-3b5e06241afmr623534a91.10.1796357259762;
        Thu, 03 Dec 2026 20:07:39 -0800 (PST)
Received: from localhost ([153.61.198.243])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5de13b6c3sm712339a91.0.2026.12.03.20.07.39
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 20:07:39 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Fri, 04 Dec 2026 04:07:38 +0000
Message-Id: <DNBNI47GL7FY.2DWVKH64AY4SL@gmail.com>
Cc: <linux-kselftest@vger.kernel.org>, "Daniel Borkmann"
 <daniel@iogearbox.net>, "Andrii Nakryiko" <andrii@kernel.org>, "Eduard
 Zingerman" <eddyz87@gmail.com>, "Kumar Kartikeya Dwivedi"
 <memxor@gmail.com>, "Martin KaFai Lau" <martin.lau@linux.dev>, "Song Liu"
 <song@kernel.org>, "Yonghong Song" <yonghong.song@linux.dev>, "Jiri Olsa"
 <jolsa@kernel.org>, "Emil Tsalapatis" <emil@etsalapatis.com>, "Ihor
 Solodrai" <ihor.solodrai@linux.dev>, "Shuah Khan" <shuah@kernel.org>,
 =?utf-8?q?Daniel_M=C3=BCller?= <deso@posteo.net>
Subject: Re: [PATCH bpf] libbpf: Ignore integer type names in CO-RE type
 matching
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Haowen Deng" <denghaowen59@gmail.com>, <bpf@vger.kernel.org>
In-Reply-To: <20261202141620.366-1-denghaowen59@gmail.com>
References: <20261202141620.366-1-denghaowen59@gmail.com>
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Wed, Dec 02, 2026 at 06:16 AM Haowen Deng <denghaowen59@gmail.com> wrote:
> Skip the integer name comparison and use the existing size and
> signedness checks. Add a BPF selftest that checks differently named
> integer parameters and verifies that a change in size or signedness
> still prevents a match.

That's not enough for char.
The kernel uses -funsigned-char since
commit 3bc753c06dd0 ("kbuild: treat char as always unsigned").
char is signed in bpf progs.
So local_sgn is 1, targ_sgn is 0 and this line returns 0:

	return local_t->size == targ_t->size && local_sgn == targ_sgn;

  prog type       vmlinux type        today  patch
  --------------  ------------------  -----  -----
  unsigned short  short unsigned int  0      1
  char            char                0      0
  bool            char                0      1

'char comm[16]' and 'const char *' args still don't match.
Same for trace_event_raw_* from vmlinux.h. They end with 'char __data[]'.
Same name and size is the same C type. Lets ignore the sign in that case.

> +static void test_integer_type_names(void)
> +{

No need for 47 lines that call libbpf internals.
With the fix the existing cases check the size and the sign.
a_struct___diff_sz is int vs long. int_typedef___diff is int vs unsigned.
Two lines in the existing progs cover the rest.
With these two lines I expect this from reading the code:

  subtest            today  patch  patch + diff
  -----------------  -----  -----  ------------
  type_based___diff  FAIL   OK     OK
  kernel             FAIL   FAIL   OK

The diff is on top of your patch. relo_core.c and both progs compile.

diff --git a/Documentation/bpf/llvm_reloc.rst b/Documentation/bpf/llvm_reloc.rst
index 44188e2..c420980 100644
--- a/Documentation/bpf/llvm_reloc.rst
+++ b/Documentation/bpf/llvm_reloc.rst
@@ -323,7 +323,8 @@ Notes:
 * The ``BPF_CORE_TYPE_MATCHES`` queries matching relation, defined as
   follows:
 
-  * for integers: types match if size and signedness match;
+  * for integers: types match if size and signedness match, ``char`` matches
+    ``char`` of any signedness;
   * for arrays & pointers: target types are recursively matched;
   * for structs & unions:
 
diff --git a/tools/lib/bpf/relo_core.c b/tools/lib/bpf/relo_core.c
index 9d81688..9c287cd 100644
--- a/tools/lib/bpf/relo_core.c
+++ b/tools/lib/bpf/relo_core.c
@@ -1548,6 +1548,7 @@ static int bpf_core_composites_match(const struct btf *local_btf, const struct b
  * Then, depending on type:
  * - integers:
  *   - match if size and signedness match
+ *   - char matches char of any signedness
  * - arrays & pointers:
  *   - target types are recursively matched
  * - structs & unions:
@@ -1654,7 +1655,13 @@ recur:
 		local_sgn = btf_int_encoding(local_t) & BTF_INT_SIGNED;
 		targ_sgn = btf_int_encoding(targ_t) & BTF_INT_SIGNED;
 
-		return local_t->size == targ_t->size && local_sgn == targ_sgn;
+		if (local_t->size != targ_t->size)
+			return 0;
+
+		/* signedness of plain char depends on compiler flags */
+		return local_sgn == targ_sgn ||
+		       bpf_core_names_match(local_btf, local_t->name_off,
+					    targ_btf, targ_t->name_off);
 	}
 	case BTF_KIND_PTR:
 		if (local_k != targ_k)
diff --git a/tools/testing/selftests/bpf/prog_tests/core_reloc.c b/tools/testing/selftests/bpf/prog_tests/core_reloc.c
index a6690a3..80432c4 100644
--- a/tools/testing/selftests/bpf/prog_tests/core_reloc.c
+++ b/tools/testing/selftests/bpf/prog_tests/core_reloc.c
@@ -7,7 +7,6 @@
 #include <sys/mman.h>
 #include <sys/syscall.h>
 #include <bpf/btf.h>
-#include "bpf/relo_core.h"
 #include "bpftool_helpers.h"
 
 static int duration = 0;
@@ -1148,54 +1147,8 @@ cleanup:
 	}
 }
 
-static void test_integer_type_names(void)
-{
-	static const struct {
-		const char *label;
-		int size;
-		int encoding;
-		int expected;
-	} cases[] = {
-		{ "same_size_and_signedness", 2, 0, 1 },
-		{ "different_size", 4, 0, 0 },
-		{ "different_signedness", 2, BTF_INT_SIGNED, 0 },
-	};
-	int i, local_int, local_proto, targ_int, targ_proto;
-	struct btf *btf;
-
-	btf = btf__new_empty();
-	if (!ASSERT_OK_PTR(btf, "btf_new"))
-		return;
-
-	local_int = btf__add_int(btf, "unsigned short", 2, 0);
-	if (!ASSERT_GT(local_int, 0, "local_int"))
-		goto out;
-	local_proto = btf__add_func_proto(btf, 0);
-	if (!ASSERT_GT(local_proto, 0, "local_proto") ||
-	    !ASSERT_OK(btf__add_func_param(btf, "mode", local_int), "local_param"))
-		goto out;
-
-	for (i = 0; i < ARRAY_SIZE(cases); i++) {
-		targ_int = btf__add_int(btf, "short unsigned int", cases[i].size,
-					cases[i].encoding);
-		if (!ASSERT_GT(targ_int, 0, "targ_int"))
-			goto out;
-		targ_proto = btf__add_func_proto(btf, 0);
-		if (!ASSERT_GT(targ_proto, 0, "targ_proto") ||
-		    !ASSERT_OK(btf__add_func_param(btf, "mode", targ_int), "targ_param"))
-			goto out;
-
-		ASSERT_EQ(bpf_core_types_match(btf, local_proto, btf, targ_proto),
-			  cases[i].expected, cases[i].label);
-	}
-out:
-	btf__free(btf);
-}
-
 void test_core_reloc(void)
 {
-	if (test__start_subtest("integer_type_names"))
-		test_integer_type_names();
 	run_core_reloc_tests(false);
 }
 
diff --git a/tools/testing/selftests/bpf/progs/core_reloc_types.h b/tools/testing/selftests/bpf/progs/core_reloc_types.h
index 5760ae0..db768b9 100644
--- a/tools/testing/selftests/bpf/progs/core_reloc_types.h
+++ b/tools/testing/selftests/bpf/progs/core_reloc_types.h
@@ -990,7 +990,7 @@ struct a_complex_struct___diff {
 		struct a_struct___forward *a;
 		void *b;
 	} x;
-	volatile long y;
+	volatile long long y;
 };
 
 union a_union___diff {
diff --git a/tools/testing/selftests/bpf/progs/test_core_reloc_kernel.c b/tools/testing/selftests/bpf/progs/test_core_reloc_kernel.c
index ee4a601..31e6f4b 100644
--- a/tools/testing/selftests/bpf/progs/test_core_reloc_kernel.c
+++ b/tools/testing/selftests/bpf/progs/test_core_reloc_kernel.c
@@ -37,6 +37,7 @@ struct mm_struct___wrong {
 
 struct task_struct___local {
     int pid;
+    char comm[16];
     struct mm_struct___wrong *mm;
 };
 

Also say in the commit log that bool now matches u8
and long matches long long.
Pls split libbpf and selftests changes and target bpf-next.

pw-bot: cr
