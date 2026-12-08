Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796703471;
	b=iIgaeuD7l/PPysZMm48iuz975mJ9ExmWsDcvcKH6asQqV0pRfHJlDC64LdVAwkoEDPPa
	 zJ62ULut1HIGdQhBIxtLll7tQ0cdmYiaIbniy2dnpArGK69XfOTqh6Szg9RcfkOaJEymk
	 mC8gzNP+YE78n56Fd/wLCe2ltdAXYKNXfgEX1AFtsG3lT8bRNy0KJyXzOVCm2wWohHsMQ
	 ur28aAWW4bP3DNgV2d9kNBZGjB90kgNu7ulia+fnAqGXujdT9oGRUEsMaF3T/p4kFHXeE
	 h19D3J3m7CU3OhK3jkrufr6xkXWd6BVK05XXPCAzLf5Xnia7iic6r3nV3pxEMJbHOzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796703471;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=VcylO7H+t4X3Ihs3I5paKTflitzr0P03Nj6ScyjgpDQ=;
	b=IFUNV0hhq3xxK6bFfLDkNy1bmc87cDYFcbiaeHqJOlwAIZukVGJNr1rSIC1ty7uYNTDr
	 SSvKFz+dWjWZ0FvFe/opIvViu+bZSuhA+VvPLOSgy264/xTUO6Wqj8AzsMu2Y6Ubb3O4q
	 5/E/HrA9UZV07rheE92CvMhxd3g3XcYODt/WPEFxgjKgPyasrNjdyk0sUG7wLKd9OEoj/
	 yMD0VpGHfLY1Rl59gQ/FLv6G2ox5L6gMClSe0cLqBD3jIHWVCLBA+3g/nVQ0qRlALfjbF
	 EUnHALR6e2mUFj+Dh+HZZaylQ4KesvYe/3FVX2NTJmAjQoIH4+ENCil1PAxuQ86HAkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r90Kchaa;
	arc=none smtp.remote-ip=209.85.210.180
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com [209.85.210.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 932F8606A31D
	for <linux-kselftest@vger.kernel.org>; Tue,  8 Dec 2026 04:17:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 932F8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r90Kchaa
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-8e1cd45e26dso1226581b3a.0
        for <linux-kselftest@vger.kernel.org>; Mon, 07 Dec 2026 20:17:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796703470; x=1797308270; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=VcylO7H+t4X3Ihs3I5paKTflitzr0P03Nj6ScyjgpDQ=;
        b=r90Kchaa6ZoiH2DQnR6ePd0UfxQcvruKAHdB0ddctPWKHaVtLOy5PFb+oMlOBPTGEN
         xoxIRlr5Aqq5eULMT33do8ch8Dl2gojjYn0O8ctBwamRjSnnlDZXWW8GBL26dQGMcyqA
         wr/D6x6hjJVx5gGVpgYospyxInHW1vl6doVawdRokHGAHjR+cRK1uw+yBFLMZpw+UDrl
         fQfQg1nnm1eNsHgJiHVE5IR6oK3F+zlsiyJl4xkJim8ekmk0r2GH35w438XB66tv0T5B
         05YATOXCmQhh5nBEynN1JN3r1pQalkWaJn/rkz43QMMxGOxzK6qKcyTrS2q5gnIaoYsI
         nG3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796703470; x=1797308270;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VcylO7H+t4X3Ihs3I5paKTflitzr0P03Nj6ScyjgpDQ=;
        b=J/mkx51coygQmp/aDigh1tTzJnDD/xlDJ9t638oJ0Nxi0jW00m3Ja05jm+oUKHbwhU
         hIp/gsXyacZiDoHp8YSeJbG7iRlwX+EXQtWQnbquC3+a/ylt9nOkppiaxtCBEwkD3pA0
         hZwRj9N2U7BOze6TmdCWEl2L6Z0eOUmZj0qs4saFiYwq8USJ6dauCs6PYnmC1ktMZyZt
         PzIJNZNQrr27vM1Pb1uqRSzo0RoIo16REdpaZEJeZkmNr8V6qb9Ox+C5fckELp1xJ3Ce
         ZfOkQJHaXrAMtcR65RjUfTcSLh7eSIcz8Ha7W5d6VM8pBtds0qlqbx+ggMi9Swjt3bZ4
         pwNw==
X-Forwarded-Encrypted: i=1; AL+hErFZi78U2lW5/lyjlUmFPoQzjbpjqGKzpq5yLx2au2w5VKmLZzVtOTtNYQm9JDloe2G+w1om0yqk+6rw0uzULYU=@vger.kernel.org
X-Gm-Message-State: APuU4Z85OfbdR1rIdJvtyVXXncTaaJblbktLQDXgNMBBMtRg7TevO0Nx
	H0f4BMGyg+pS4YGLEJ4eSAQq7sZtY8n1b6SyP2itEuPYGTp8KMQHeSeDdN7ghg==
X-Gm-Gg: AZFdTZdA1RrKMPe6p0UoIRyRXX8Ia+pP0LIv8CLEH/UFFoHp13esReWsM370csZMNcJ
	+jqUMi86Ylb6skD9NdgDlaC2+j+uhSRmCY4s+rJBQHOQwPkVe0Si4mRjG8I1TAedpgY8w28Irm7
	YGWtxnog0EtH3wV+1I4iZ2s18VnOOLOA+1l/VDxRrus+oXiVmBL2WM3rZGPtmDe2uRqQajCmTjy
	eg6pNzOcdoMQg2JBgOfTBhMieu1lwJVlPtwiuyfH2o0tO3a+eFdEL7qUqjoQhVq31J0Q0io8/jt
	9M7tNh2+A8HWT17QzS8c7p1m8rMSsYA2NNvyIyy8oaRLEN/PUJtqqBbIiwuI0CKXRxofhgvuMRB
	+5HjcwFGeP+f3IF3IxrRw/wY+B3o9Mu3KRV+LO8RyjcqtrBXADVmJHfiRCffCO1ufsTH6wAo2iZ
	8TkkrbU3wVSwpBxMs8OVMBSWlcOHA+Gk+Hzv26qgep2MYcdmqsekGzgTkTt7SoW7BGH+OC/egRR
	d7YPkRKvAnRXqMqf98oFbaipIet9bsDFsKa68GveeCpfLtJqjuK3ITC84HdGzGxpP1NB+AEAClr
	3I1EDNbeWccETfJDu4rIEF+OpWk7qy8J6JC1+CA97Is19AbyzT68rW1V12xFIXBkOBPhfSd56PR
	P9DElduWNKaLNL3gqh2TMbHldK9Bum9AskRQ=
X-Received: by 2002:a05:6a00:2d87:b0:8e2:80ca:5330 with SMTP id d2e1a72fcca58-8e280ca5516mr3811675b3a.5.1796703469809;
        Mon, 07 Dec 2026 20:17:49 -0800 (PST)
Received: from localhost ([153.61.198.244])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e1c8744120sm2672773b3a.28.2026.12.07.20.17.48
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 20:17:49 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Tue, 08 Dec 2026 04:17:48 +0000
Message-Id: <DNF282SFLR8W.3LOU8D4BED8TG@gmail.com>
Cc: "Aaron Tomlin" <atomlin@atomlin.com>, "Andrew Morton"
 <akpm@linux-foundation.org>, "Andrii Nakryiko" <andrii@kernel.org>, "Arnd
 Bergmann" <arnd@arndb.de>, "Daniel Borkmann" <daniel@iogearbox.net>,
 "Daniel Gomez" <da.gomez@kernel.org>, "Eduard Zingerman"
 <eddyz87@gmail.com>, "Emil Tsalapatis" <emil@etsalapatis.com>, "Ihor
 Solodrai" <ihor.solodrai@linux.dev>, "Jiri Olsa" <jolsa@kernel.org>,
 "Jonathan Corbet" <corbet@lwn.net>, "Kumar Kartikeya Dwivedi"
 <memxor@gmail.com>, "Luis Chamberlain" <mcgrof@kernel.org>, "Martin KaFai
 Lau" <martin.lau@linux.dev>, "Nathan Chancellor" <nathan@kernel.org>,
 "Nicolas Schier" <nsc@kernel.org>, "Petr Pavlu" <petr.pavlu@suse.com>,
 "Randy Dunlap" <rdunlap@infradead.org>, "Sami Tolvanen"
 <samitolvanen@google.com>, "Shuah Khan" <shuah@kernel.org>, "Shuah Khan"
 <skhan@linuxfoundation.org>, "Song Liu" <song@kernel.org>, "Yonghong Song"
 <yonghong.song@linux.dev>
Subject: Re: [PATCH bpf-next 0/6] Include all global vars in vmlinux &
 module BTF
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Stephen Brennan" <stephen.s.brennan@oracle.com>, <bpf@vger.kernel.org>,
 <linux-arch@vger.kernel.org>, <linux-debuggers@vger.kernel.org>,
 <linux-doc@vger.kernel.org>, <linux-kbuild@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <linux-kselftest@vger.kernel.org>,
 <linux-modules@vger.kernel.org>
In-Reply-To: <20261208010400.2462647-1-stephen.s.brennan@oracle.com>
References: <20261208010400.2462647-1-stephen.s.brennan@oracle.com>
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

On Mon, Dec 07, 2026 at 05:03 PM Stephen Brennan <stephen.s.brennan@oracle.com> wrote:
> Since this extra BTF data is not expected to be frequently used, we need
> a way to have it enabled without costing much system memory. We use the
> same tristate approach as was introduced for BTF inline call site info:
> a new "vmlinux.global" sysfs file is created. The data itself can be
> built-in, or built as a module which is loaded on demand.

Let's put the VARs into .BTF.inline instead.
vmlinux.inline is loaded on demand already.
Then no need for the 2nd tristate, ko, ELF section and sysfs file.
The kernel code doesn't change, and the next kind of debug info can go
there too.

Also drop DATASECs. kallsyms has the addresses.
Without the offsets there is nothing to dedup, nothing overlaps, and
kallsyms can stay where it is.

The cost: a debugger that needs only the VARs loads 11.6 MiB more.
The name .inline doesn't fit then. It's new in 7.4, so it can still be
renamed. The diff doesn't do that.

It replaces the whole series:

diff --git a/lib/Kconfig.debug b/lib/Kconfig.debug
index 1d35a99..caad9e7 100644
--- a/lib/Kconfig.debug
+++ b/lib/Kconfig.debug
@@ -430,7 +430,7 @@ config DEBUG_INFO_BTF_MODULES
 	  Generate compact split BTF type information for kernel modules.
 
 config DEBUG_INFO_BTF_INLINE
-	tristate "Provide information about inline sites in BTF"
+	tristate "Provide information about inline sites and variables in BTF"
 	default n
 	depends on DEBUG_INFO_BTF && PAHOLE_HAS_INLINE && SYSFS
 	select DEBUG_INFO_BTF_MODULES if MODULES
@@ -439,7 +439,7 @@ config DEBUG_INFO_BTF_INLINE
 	  These sections contain split BTF relative to the kernel or module BTF
 	  and are made available in /sys/kernel/btf with a ".inline" suffix.
 	  The information describes inline locations and how to retrieve their
-	  associated parameters.
+	  associated parameters. It also has the types of global variables.
 
 config MODULE_ALLOW_BTF_MISMATCH
 	bool "Allow loading modules with non-matching BTF type info"
diff --git a/scripts/Makefile.btf b/scripts/Makefile.btf
index 8cd8c88..7c2513a 100644
--- a/scripts/Makefile.btf
+++ b/scripts/Makefile.btf
@@ -24,7 +24,7 @@ pahole-flags-y						+= --lang_exclude=rust
 
 btf-inline := $(CONFIG_DEBUG_INFO_BTF_INLINE)
 ifneq ($(btf-inline),)
-btf-inline-feat := inline
+btf-inline-feat := inline,global_var
 pahole-flags-$(call test-ge, $(pahole-ver), 132) += --btf_features=$(btf-inline-feat)
 endif
 
diff --git a/tools/bpf/resolve_btfids/btf_colors.c b/tools/bpf/resolve_btfids/btf_colors.c
index 5d307d7..5f61d27 100644
--- a/tools/bpf/resolve_btfids/btf_colors.c
+++ b/tools/bpf/resolve_btfids/btf_colors.c
@@ -126,6 +126,9 @@ int btf_split_by_color(struct btf *src, const __u8 *colors,
 	for (i = start_id; i < type_cnt; i++) {
 		if (colors[i] != BTF_COLOR_LOC)
 			continue;
+		/* VARs are enough, kallsyms has the addresses */
+		if (btf_is_datasec(btf__type_by_id(src, i)))
+			continue;
 		err = btf__add_type(inline_btf, src, btf__type_by_id(src, i));
 		if (err < 0)
 			goto out;
diff --git a/tools/bpf/resolve_btfids/main.c b/tools/bpf/resolve_btfids/main.c
index 919b301..1ea5671 100644
--- a/tools/bpf/resolve_btfids/main.c
+++ b/tools/bpf/resolve_btfids/main.c
@@ -1787,7 +1787,12 @@ static bool keep_in_base_btf(struct object *obj, const struct btf_type *t)
 	case BTF_KIND_LOC_PARAM:
 	case BTF_KIND_LOC_PROTO:
 	case BTF_KIND_LOCSEC:
+	case BTF_KIND_VAR:
 		return false;
+	case BTF_KIND_DATASEC:
+		/* The verifier needs percpu variables only */
+		name = btf__name_by_offset(obj->btf, t->name_off);
+		return !strcmp(name, ".data..percpu");
 	default:
 		/*
 		 * Ordinary types stay in base btf even if only inline records use them.
@@ -1809,11 +1814,12 @@ static int color_btf(struct object *obj, __u8 *colors)
 	worklist = malloc((type_cnt - start_id ?: 1) * sizeof(*worklist));
 	if (!worklist)
 		return -ENOMEM;
-	/* First, mark all types reachable from LOC BTF entries. */
+	/* First, mark all types reachable from LOC BTF entries and variables. */
 	for (i = start_id; i < type_cnt; i++) {
 		const struct btf_type *t = btf__type_by_id(btf, i);
 
-		if (!btf_is_locsec(t) && !btf_is_loc_proto(t) && !btf_is_loc_param(t))
+		if (!btf_is_locsec(t) && !btf_is_loc_proto(t) && !btf_is_loc_param(t) &&
+		    !btf_is_var(t) && !btf_is_datasec(t))
 			continue;
 		btf_mark_reachable(btf, i, BTF_COLOR_LOC, colors, worklist);
 	}

pw-bot: cr
