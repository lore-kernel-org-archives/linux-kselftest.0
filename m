Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798005713;
	b=hLVwzTn6qkHbHAx/GZCh9tpIfecqUWE+8d9fBivz2ckpWcH3zSg12Lt+JoC0SjzRtcan
	 QNtenxBTQ1nlQRNYLVKLnkbFarB/XiGGqko708vb9SCECkXmUlwDQtcNq/5Bb1cGYwSJg
	 jp6aUinWjCXSaCZWCl4v/oV2ApfLqtT4ieXWui8R6SZiwy9d6x152luG0qQ4O7JMAeGUD
	 K0wM+nHQ6Ea2pCJLtGm4Rf2nWiXBtib/bNiwrpd/NzFMgmpfkry0lksschJgEXcmydObp
	 Cz7VSg9Br+FGxRnZ9ke0JxptlWO6xjQBB13AQT9PK1tudoGaDXdS4QNlj+s8Q9BHp3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798005713;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=qEREo8LxLOuf6YyWPmTzDB+IZElXYROnyMs57bKkKZI=;
	b=DbDycqszMkyTZhaKocRypoV8h7ePnbQyAl25fGxd07aRdv2UQVibGidgWyH0yps+74dT
	 8KIeh4idoLsr+WIIk4uaj7T8J5ynR0ka38sBia9xipqwCIur9avP542bLD3kC8LFcUNy+
	 alkx0KkFdERhZwbZ3Zm5TqtFaZKgBcUjlyeRF7jS4Sy8x62NzG2GoQIl/azdfsmFcN0iv
	 QQJGzgu8c7OqH4OgrJn2j1l5YH2Tka+m1pu6fgzh02MuUKEqxbTHCpvZGlc3z1wsIGQtU
	 Ls/A/MHbifDaY+6RZWnBO10A9xAqbSDSyM+D/3tYwMwWPozUdMrTx0YKN90y01XekLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j8O0VDis;
	arc=none smtp.remote-ip=209.85.221.169
Received: from mail-vk1-f169.google.com (mail-vk1-f169.google.com [209.85.221.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C683606A333
	for <linux-kselftest@vger.kernel.org>; Wed, 23 Dec 2026 06:01:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C683606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j8O0VDis
Received: by mail-vk1-f169.google.com with SMTP id 71dfb90a1353d-5f1cf7d8e5aso469977e0c.3
        for <linux-kselftest@vger.kernel.org>; Tue, 22 Dec 2026 22:01:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798005712; x=1798610512; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qEREo8LxLOuf6YyWPmTzDB+IZElXYROnyMs57bKkKZI=;
        b=j8O0VDisfWpHsKoA930zlKJGpowZQjXRFilbCgxqc72hiYSSYis+WXnw1YPYl92sVA
         BhS41HvWV3R/BkM+mzNT37cpRALcoghz1mR8CaoVMou1xyB643Nkuh8bzAOHkEwX4rUB
         5JChBfh8ltNpD226vVBDKMz2+LweJg2gLmW9kHvlo3fsyfgJfO/oAh+QPAav4Dttf+2P
         Rwkmmw2LfudtUdpCxD/k2MqKISGq4txom+CWUEWcK9HdI8YPWk+PuQl3/RFmqxBNAi/v
         F7VHwJfZs/iaRA+2RNBepNmVT9DRTjDtBfHTxDBk1UeCv7/RlfrtrQI0XD/MwCOSUb7q
         IftQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798005712; x=1798610512;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qEREo8LxLOuf6YyWPmTzDB+IZElXYROnyMs57bKkKZI=;
        b=oAOHaHniugRm36/QQzFl8CyU1GGYBUKckZ1gvhBOW9v5K+Fhk17xqxNAizrfFeFQSg
         O4wwoNQC0o/TvpYUxe7GIDEB4IOhh1ILajVzAY79UjEXRpkMvewGIDl7vwYpSCbNmMvP
         E8G99WFQujqnAm47QRBaJObktRQ6hvwlqZmUlkfAxpQRWgc3JsVqJIk5tpg4qgqDNHje
         Uj2tB2OLx0lRbsEyaQQMtEdVkGfc2wnaJFcouLATpNgOPAkK9y9Aqm2BPJw3buN0QtJm
         qmcJKrlEtCcN4cyYcURIQYdN7VNCV2u8aIxEpX53th2DiCodpqM7rFvUVMjxeNOenU9P
         fh6g==
X-Forwarded-Encrypted: i=1; AL+hErGt9sDsZPr7MSZh9ukOO8VbvrLLpG0elq0fGPHbtWAlSMrkB/Tnprb4NbQEhzRueJCDRdqYJAP5b5WaOgz8+Xw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGEFBxl/pMtdCNH9rQmsoVio4q9hQLC9L6FdQ4VB0BiudMje7rt
	6X/fOZ8eyGtpbG+Z6c4as2t6jJlY1y5CBbVf5w46yOS4o9UdNP+la/Sj
X-Gm-Gg: AZFdTZdHZjHSMEVlmqHzULlWSvNhFA1jTmOKr/zrj8fh/1st05So1OmbQPsEcrrltrj
	1lZ/zAeoZ+mxfPswgO6jQVMTML1To9fAyJtHVYNzm/t7/DwophBo9sXxA+jdfGHVjOqHcOj1WRu
	qPCtjSml2YxEQOGYSpbaQRYduwyirzRvVsPy8QpOcpadTz14P+ftT4Gv54VOBDGBG9VFvHqIC8o
	fW3XRVpX9ZfOK7et5v5xo+Ic0ekN2eXLBzh43cZdCJCenkPNhHj72Iel2W/9uJVL/NI654Oj7v6
	FfU/jyanUJ69WzK0DVsexyw7LgPbIxZC7MCNy1fZ8L5zru0CWDc7D4I0TrsT2BDIOGHkxWmxNFW
	rqRh00H+8LG1WLziTHbcWFyKxDI3V/ftNrPLuE3NslzJAZX6YQyIArg/MmD6wTlRtTpRwvaAuHU
	AOWoOpGgmeseGr1iLjwNEYwH+IqzFk5FKkjtVTvhNZlAzG5pV9Q1Br+niYzIZv9AyHp9Cem9ZJ7
	QufVfF/zDAXUYa+6xVr/t5OpW7lCgXgLUA3tYHLs5ZC1/vyusRHO1zxgJ5K/SlXh3+HNzlOrOGa
	1pgnPewa3gdkmzhpfm/0z47rB2LB/JMIu4XEBRhUWgYvM8e64QK2pBPWtMcduxa7n0F7N5t6fvR
	yOoZ1msvCEZLvccvukOdwCPWfQlYYulpknUez5Ld9Jin79gjaPNi4M1ZgBqImPG8sW96/g78Z0D
	qM1y4xtxN3nRd8NvLQ38M=
X-Received: by 2002:a05:6122:469c:b0:5f0:4e65:6b14 with SMTP id 71dfb90a1353d-5f1f4bc2385mr1423097e0c.5.1798005711763;
        Tue, 22 Dec 2026 22:01:51 -0800 (PST)
Received: from [127.0.0.1] (14.43.72.136.bc.googleusercontent.com. [136.72.43.14])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f1d902913esm3675358e0c.10.2026.12.22.22.01.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 22:01:50 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Tue, 22 Dec 2026 22:01:48 -0800
Message-Id: <DNRVTVJ1Y4WB.1ZPSVPHBDI7Y4@gmail.com>
Cc: "Eduard Zingerman" <eddyz87@gmail.com>, "Kumar Kartikeya Dwivedi"
 <memxor@gmail.com>, "Martin KaFai Lau" <martin.lau@linux.dev>, "Song Liu"
 <song@kernel.org>, "Yonghong Song" <yonghong.song@linux.dev>, "Jiri Olsa"
 <jolsa@kernel.org>, "Emil Tsalapatis" <emil@etsalapatis.com>, "Ihor
 Solodrai" <ihor.solodrai@linux.dev>, "Puranjay Mohan"
 <puranjay@kernel.org>, "Paul Walmsley" <pjw@kernel.org>, "Palmer Dabbelt"
 <palmer@dabbelt.com>, "Albert Ou" <aou@eecs.berkeley.edu>, "Alexandre
 Ghiti" <alex@ghiti.fr>, "Hengqi Chen" <hengqi.chen@gmail.com>, "WANG
 Xuerui" <kernel@xen0n.name>, "Shuah Khan" <shuah@kernel.org>,
 <bpf@vger.kernel.org>, <linux-riscv@lists.infradead.org>,
 <loongarch@lists.linux.dev>, <linux-kselftest@vger.kernel.org>
Subject: Re: [PATCH bpf v2 0/3] bpf: Fix bpf_strrchr() char handling and
 RV64/LoongArch64 narrow unsigned kfunc args
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Li Ruijian" <li.richking@gmail.com>, "Daniel Borkmann"
 <daniel@iogearbox.net>, "Andrii Nakryiko" <andrii@kernel.org>,
 =?utf-8?q?Bj=C3=B6rn_T=C3=B6pel?= <bjorn@kernel.org>, "Pu Lehui"
 <pulehui@huawei.com>, "Tiezhu Yang" <yangtiezhu@loongson.cn>, "Huacai Chen"
 <chenhuacai@kernel.org>
In-Reply-To: <20261223054712.3047320-1-li.richking@gmail.com>
References: <20261223054712.3047320-1-li.richking@gmail.com>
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

On Tue, Dec 22, 2026 at 09:47 PM Li Ruijian <li.richking@gmail.com> wrote:
> Fix the RV64 and LoongArch64 BPF JITs first (patches 1 and 2) so narrow
> unsigned kfunc arguments are properly zero-extended, then switch
> bpf_strrchr() to char and enable the high-bit selftest (patch 3).

No need to change the JITs for this.
llvm already zero-extends u8 and u16 args in the prog.
The problem is plain char. It's signed in the prog and unsigned
in the kernel. A kfunc shouldn't take it by value.

strchr(), strnchr(), strchrnul() and strrchr() in lib/string.c
take int and compare with (char)c. Do the same in the kfuncs.
Drop patches 1 and 2. Keep the selftest.


diff --git a/kernel/bpf/helpers.c b/kernel/bpf/helpers.c
index b35b37ca09f0..c0efe1cf3e0d 100644
--- a/kernel/bpf/helpers.c
+++ b/kernel/bpf/helpers.c
@@ -4142,7 +4142,7 @@ __bpf_kfunc int bpf_strncasecmp(const char *s1__ign, const char *s2__ign, size_t
  * * %-E2BIG  - @s__ign is too large
  * * %-ERANGE - @s__ign is outside of kernel address space
  */
-__bpf_kfunc int bpf_strnchr(const char *s__ign, size_t count, char c)
+__bpf_kfunc int bpf_strnchr(const char *s__ign, size_t count, int c)
 {
 	char sc;
 	int i;
@@ -4153,7 +4153,7 @@ __bpf_kfunc int bpf_strnchr(const char *s__ign, size_t count, char c)
 	guard(pagefault)();
 	for (i = 0; i < count && i < XATTR_SIZE_MAX; i++) {
 		__get_kernel_nofault(&sc, s__ign, char, err_out);
-		if (sc == c)
+		if (sc == (char)c)
 			return i;
 		if (sc == '\0')
 			return -ENOENT;
@@ -4179,7 +4179,7 @@ err_out:
  * * %-E2BIG  - @s__ign is too large
  * * %-ERANGE - @s__ign is outside of kernel address space
  */
-__bpf_kfunc int bpf_strchr(const char *s__ign, char c)
+__bpf_kfunc int bpf_strchr(const char *s__ign, int c)
 {
 	return bpf_strnchr(s__ign, XATTR_SIZE_MAX, c);
 }
@@ -4196,7 +4196,7 @@ __bpf_kfunc int bpf_strchr(const char *s__ign, char c)
  * * %-E2BIG  - @s__ign is too large
  * * %-ERANGE - @s__ign is outside of kernel address space
  */
-__bpf_kfunc int bpf_strchrnul(const char *s__ign, char c)
+__bpf_kfunc int bpf_strchrnul(const char *s__ign, int c)
 {
 	char sc;
 	int i;
@@ -4207,7 +4207,7 @@ __bpf_kfunc int bpf_strchrnul(const char *s__ign, char c)
 	guard(pagefault)();
 	for (i = 0; i < XATTR_SIZE_MAX; i++) {
 		__get_kernel_nofault(&sc, s__ign, char, err_out);
-		if (sc == '\0' || sc == c)
+		if (sc == '\0' || sc == (char)c)
 			return i;
 		s__ign++;
 	}
@@ -4239,7 +4239,7 @@ __bpf_kfunc int bpf_strrchr(const char *s__ign, int c)
 	guard(pagefault)();
 	for (i = 0; i < XATTR_SIZE_MAX; i++) {
 		__get_kernel_nofault(&sc, s__ign, char, err_out);
-		if (sc == c)
+		if (sc == (char)c)
 			last = i;
 		if (sc == '\0')
 			return last;

pw-bot: cr
