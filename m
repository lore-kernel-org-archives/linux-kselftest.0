Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796170579;
	b=l5xSeSwxteOrTfCgouYaEeiE5rwZLj4vaOCK7WD/RkXBDssYx8yA/glWJn5pYZQUh+2p
	 +S0g1IcmAE0HuD2jHdeIzcCajaPXysN0IC3uNNUCZ7rpVZalwk1xPS7M3ApoG6VXuvXio
	 bKMe33Z8rxzUo19hyrRw9zRq+g3YW8/gB13YYTQfafkI91Rytvr7j5lkttYxtQdaKGLuy
	 TYDL2ExD4ff6noSTvL3qbP6ysTbPombVklMPvAhYQX9PNObtQ1eVNgYcYS9RbZYyotfR1
	 TKhhZbhgymW9+lpwL2cXL5aBGKZ0GiPzdhagyz1RKAJJab3xdVs7UYIVE8ycjljFKMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796170579;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=FfeoRE2WgfMFZianO/2oCrm91wE8bE3mESPBwA19XOk=;
	b=dUj9yBmyd/jB0ExXan3Jqncrl4kbKsyitfYD5If9+1/HBKnza6kOuoYSs6JQtekbHsvc
	 nmabZAuAQXJrY2GilFRwaO5b453wtEuvhAPlrig2r5u52KPoTKuKn0MBxkgsWAX/57sdM
	 F/ALZucHx/HzuB1qV6SpD5qRddMCnHIMhOQ6V/XdZjfD37XiLI87krLHVPer0/IvwDOpx
	 ObF5QnE87yChct21aKnhmBDGnGe0cpjHY4eUoWZC9WEqpJ71z3ZVwuhSh7dgDb1R2aIPQ
	 uizmF6Ah58euLgBGeqIdMccIQwzksSH7q7KongHhBlKzuAmwt8LD3CWs5NlEn1YH6Iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--wusamuel.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=mcNygOcM;
	arc=none smtp.remote-ip=209.85.161.72
Received: from mail-oo1-f72.google.com (mail-oo1-f72.google.com [209.85.161.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B62D606A32C
	for <linux-kselftest@vger.kernel.org>; Wed,  2 Dec 2026 00:16:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B62D606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--wusamuel.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=mcNygOcM
Received: by mail-oo1-f72.google.com with SMTP id 006d021491bc7-6dd1142710fso18679534eaf.3
        for <linux-kselftest@vger.kernel.org>; Tue, 01 Dec 2026 16:16:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796170578; x=1796775378; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FfeoRE2WgfMFZianO/2oCrm91wE8bE3mESPBwA19XOk=;
        b=mcNygOcMy38emhcptPeBaOwhNiYP1cqiXeCArazidxl+NZeRQzy5IHRMZ74xf4ccfn
         RSchR9ZlHUIz3Z04pJQGTMHCjS0k+NUBGunWX7GZSy1+VKUmWGG1OyxzuRbrxIP8Gt07
         Ge889MG5GQLTUPgHsPdbIxeddTFv87YbEHpzKNFyc18jCngh0GbbTmTpDnuNmg1di15t
         QuGodYzLp2q1cyL3XbH3qyxAln1mVYojZCzhiFznJ3VCJm08VlsAcZOgDFoPuAhWPsHd
         o/5OqEufn+A8JrG1kL31JqKHVhIilZ1xjwWW45IlDviO+ECHyO0KUXg2HR9gttjvV3AB
         mktA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796170578; x=1796775378;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FfeoRE2WgfMFZianO/2oCrm91wE8bE3mESPBwA19XOk=;
        b=w5fZjaDVpqRgqlnrYbAyV01A8u8MbdXJXSArX0tGlLswp3xBpk3Tz7UjEKbYjM9WcS
         8NxLcPlY0CEdSipcRLMkygw+RZLqw550QIvMnVD67ySCKudBw08P3FvMJvdANCbxZdAZ
         Jb198c+yI48hiPC3jr/dDjQa78we3RirM2pX+A4drUq9Ig7rmIdNtZCSm3RvzhBv7SOp
         /g3po3CrsAQeg4ZnoT9+5LTXiRV19w/UniAtUA59eIAmJP1aun16+8F7baGiz2LLPRnV
         iUHA56eXySYCQzidJTjhdRrI3/sYPNwruegH+sgK0EewHHEJOAJOKhRuBnuhb/58X16g
         Q0Fw==
X-Forwarded-Encrypted: i=1; AL+hErFEYyJvBCG4T8QRji/8KtJfQhlbvn5IuAdB2W2M9l1Ux9q29nAz7OTEiGd8t2aEepH84rt5+1DvcNNetV78vWQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z9AK3a2CEy11GJSwwitPwN3r9FkXuaugezy3jkOidt0UMYEusH6
	20TWEkVdZdXzEjux6gYDlH+wQyhmnNCS9tgXOPTCSuqbP7swrB2oSWhBxkHXlio+dMl5TAo4KIi
	NOlDa7jbo+7jX2A==
X-Received: from oakt7-n1.prod.google.com ([2002:a05:687c:41c7:10b0:494:50e2:71dd])
 (user=wusamuel job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:c319:b0:71a:fce5:c67b with SMTP id 006d021491bc7-71b394959b1mr25521883eaf.45.1796170578095;
 Tue, 01 Dec 2026 16:16:18 -0800 (PST)
Date: Tue,  1 Dec 2026 16:13:51 -0800
In-Reply-To: <20261202001344.2721429-12-wusamuel@google.com>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261202001344.2721429-12-wusamuel@google.com>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261202001344.2721429-22-wusamuel@google.com>
Subject: [PATCH bpf-next v4 10/10] selftests/bpf: Test typeless module ksym resolution
From: Samuel Wu <wusamuel@google.com>
To: Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, Alexei Starovoitov <ast@kernel.org>, 
	Daniel Borkmann <daniel@iogearbox.net>, John Fastabend <john.fastabend@gmail.com>, 
	Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, 
	Luis Chamberlain <mcgrof@kernel.org>, Petr Pavlu <petr.pavlu@suse.com>, 
	Daniel Gomez <da.gomez@kernel.org>, Sami Tolvanen <samitolvanen@google.com>, 
	Aaron Tomlin <atomlin@atomlin.com>, Alexander Viro <viro@zeniv.linux.org.uk>, 
	Christian Brauner <brauner@kernel.org>, Jan Kara <jack@suse.cz>, Nathan Chancellor <nathan@kernel.org>, 
	Nick Desaulniers <ndesaulniers@google.com>, Bill Wendling <morbo@google.com>, 
	Justin Stitt <justinstitt@google.com>
Cc: david.laight.linux@gmail.com, akpm@linux-foundation.org, pmladek@suse.com, 
	Samuel Wu <wusamuel@google.com>, kernel-team@android.com, linux-kernel@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org, linux-doc@vger.kernel.org, bpf@vger.kernel.org, 
	linux-modules@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	llvm@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

The module ksym tests use typed ksyms, which libbpf resolves through
BTF. Add a weak typeless module ksym to the ksyms test, to cover the
module path of KALLSYMS_QUERY_BY_NAME.

Signed-off-by: Samuel Wu <wusamuel@google.com>
---
 tools/testing/selftests/bpf/prog_tests/ksyms.c | 9 +++++++++
 tools/testing/selftests/bpf/progs/test_ksyms.c | 4 ++++
 2 files changed, 13 insertions(+)

diff --git a/tools/testing/selftests/bpf/prog_tests/ksyms.c b/tools/testing/selftests/bpf/prog_tests/ksyms.c
index dc7aab532fb1..801d38560473 100644
--- a/tools/testing/selftests/bpf/prog_tests/ksyms.c
+++ b/tools/testing/selftests/bpf/prog_tests/ksyms.c
@@ -11,6 +11,7 @@ void test_ksyms(void)
 	struct test_ksyms *skel;
 	struct test_ksyms__data *data;
 	__u64 link_fops_addr, per_cpu_start_addr;
+	__u64 testmod_ksym_addr = 0;
 	struct stat st;
 	__u64 btf_size;
 	int err;
@@ -27,6 +28,12 @@ void test_ksyms(void)
 	if (!ASSERT_NEQ(err, -ENOENT, "__per_cpu_start: ksym_find"))
 		return;
 
+	if (env.has_testmod &&
+	    !ASSERT_OK(kallsyms_find("bpf_testmod_ksym_percpu",
+				     &testmod_ksym_addr),
+		       "bpf_testmod_ksym_percpu: kallsyms_find"))
+		return;
+
 	if (!ASSERT_OK(stat(btf_path, &st), "stat_btf"))
 		return;
 	btf_size = st.st_size;
@@ -47,6 +54,8 @@ void test_ksyms(void)
 	ASSERT_EQ(data->out__bpf_link_fops1, 0, "bpf_link_fops1");
 	ASSERT_EQ(data->out__btf_size, btf_size, "btf_size");
 	ASSERT_EQ(data->out__per_cpu_start, per_cpu_start_addr, "__per_cpu_start");
+	ASSERT_EQ(data->out__bpf_testmod_ksym_percpu, testmod_ksym_addr,
+		  "bpf_testmod_ksym_percpu");
 
 cleanup:
 	test_ksyms__destroy(skel);
diff --git a/tools/testing/selftests/bpf/progs/test_ksyms.c b/tools/testing/selftests/bpf/progs/test_ksyms.c
index 6c9cbb5a3bdf..0506bb574c4a 100644
--- a/tools/testing/selftests/bpf/progs/test_ksyms.c
+++ b/tools/testing/selftests/bpf/progs/test_ksyms.c
@@ -9,6 +9,7 @@ __u64 out__bpf_link_fops = -1;
 __u64 out__bpf_link_fops1 = -1;
 __u64 out__btf_size = -1;
 __u64 out__per_cpu_start = -1;
+__u64 out__bpf_testmod_ksym_percpu = -1;
 
 extern const void bpf_link_fops __ksym;
 extern const void __start_BTF __ksym;
@@ -16,6 +17,8 @@ extern const void __stop_BTF __ksym;
 extern const void __per_cpu_start __ksym;
 /* non-existing symbol, weak, default to zero */
 extern const void bpf_link_fops1 __ksym __weak;
+/* module symbol, weak, zero if bpf_testmod is not loaded */
+extern const void bpf_testmod_ksym_percpu __ksym __weak;
 
 SEC("raw_tp/sys_enter")
 int handler(const void *ctx)
@@ -25,6 +28,7 @@ int handler(const void *ctx)
 	out__per_cpu_start = (__u64)&__per_cpu_start;
 
 	out__bpf_link_fops1 = (__u64)&bpf_link_fops1;
+	out__bpf_testmod_ksym_percpu = (__u64)&bpf_testmod_ksym_percpu;
 
 	return 0;
 }
-- 
2.56.1.911.g883d8bcb20-goog

