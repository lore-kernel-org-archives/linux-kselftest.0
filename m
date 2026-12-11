Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796952851;
	b=LhyZmU+SYRi2STi2tARHBLUrXvQV/cQpRmdR9xAO7M6SZ/lceQl5/ZYJwR5wVwGw07qW
	 3O9UIABBUyK8pjKQMRM88bjPbfmI+BiJIPmno7CZsyOvfj4ouqaP989wYc6TgfeoXpX8/
	 rM48ubDybVYgV7h0vgpNAV8BpjxrJGIFJ/uId5fMJzFIcZ5x8z9ODJxKIMEbpaxEhWQbJ
	 zCRzc+AfZyPfcTQEvIT3u6vIQ8KQMjMsY54ZyojQUxTC3x8zbGEOFkoAfsivJyUMYSsBY
	 bCvVatpBqipuvsjhAlg3b80bgwkPNCU3OES7lS/h6wEoojwvjrqDz8kOHfPdHoNogiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796952851;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=ncciUP+58FF2Wjto1P5OO1c/gtwr3Cz41718bD3U2ds=;
	b=T/hVzKbac22w46Z5kjNy82khTz+kwCXjzfStSBL9gmUQ2mJf2l54IqwTqVlAvZ8wOwL0
	 IY9xXbTiMfhOcj3FDt0sT3/gXOTBiIYcn6qd0xPrFIYQAo/wASMLRZSWagbXt5K+SMcVX
	 Wnz9Se6QhC8K2kuDKsSZHrAB5oxpxRJ4l1XBR2kn65rxUMxA4vxJNqHqdMXaW2Z0qOB96
	 Vid3L9AjrrQPXHF6mkZZmRVLSawTjGxifoj8aupzkRM2F6b9msSc8XHYpcItah3nU+l5b
	 z/bIf4LFV0OlxTsHIcABVyn/m4vbrtIEBR9E0RxJaOoeDkDqRoRagzlDKGt2pAEB5Kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--wusamuel.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=GkKryLGp;
	arc=none smtp.remote-ip=74.125.82.72
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75220606A32E
	for <linux-kselftest@vger.kernel.org>; Fri, 11 Dec 2026 01:34:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75220606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--wusamuel.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=GkKryLGp
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-1b5b37993ecso447499c88.0
        for <linux-kselftest@vger.kernel.org>; Thu, 10 Dec 2026 17:34:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796952850; x=1797557650; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ncciUP+58FF2Wjto1P5OO1c/gtwr3Cz41718bD3U2ds=;
        b=GkKryLGplTHQXxnWIqS0E2ytBiXCGy+en3LjVR/NzREUbOFNukL1VJX2uKHYYOQm1i
         dNpsZLSkdp4lYkCtlK7EW9kqCS1FUbOmDkEZmz2tcO9GowHXDNqumNJLaZj14kRwzMu2
         HYuaZLBVuXs+sidF14g9819zVFAXstsbJMwpydYS3cqG2gchJw1zX8pz/kYP36JZBgP3
         sggCt4hI/67TRsk5O5nlGUZQ+t0LcM6qA7Tz1phE/wKXsH8sGLle2wlNpWMLeEMfJG9e
         2e3ALsNFRrkNafvrEpTY/TxjvheXxKvpFfuT2cCsPyWvBpsRJT+gkbxe4qt31iX8I4jy
         /K4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796952850; x=1797557650;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ncciUP+58FF2Wjto1P5OO1c/gtwr3Cz41718bD3U2ds=;
        b=ax1rWxWjwxyaHG4qsZrS10r+SL+yCMPhlmWUacLc/m3jn31ioDv0Zx+jl+tkOxjx0b
         07IuNV61NfoPfqqVnwpmzQVL/wx0h/j0OR92GgyrjUIhBcRPGJBCb61J1iBB8kZclbjC
         fZHi0b6yGOMtE0y8sXufPiXbUW4A+a5SkPHzErhwNJxdTQFdCG0eIRReeaJJAdM5PL4g
         BdL449GQQGZ+B1n5ri0w1/Vdu8UBK2+5YmC+DbyIuvSwxVdd6w/XFpSbThGe7fR+GqUT
         Za0JeC4bNDObw+xJ0k7IO67RZpMbn3PwE9tla+HFYlmGTp/3pJof15nvhsa2E1igT+Ag
         4ZQg==
X-Forwarded-Encrypted: i=1; AL+hErFrvfdTi6GRxs/4tpgVqmW6mOJyjCAhLxLzSJfd7ZX3p1q+PnH+KxgqkkiO4pgdsincuHmePPvWwbwZK5l1llU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHgTTKH/CuB1nX0onLtT4JmpAABCOl1uJnm4R+YoLeQNC4kYqA+
	oLe/ZCD3OcW1uf2tVC8+3LpX3Xoh4gvYCFujZu3ocvsn/lLeCuZEhfB/p45kbtbGZNRZxydbwFc
	tsxsukULAsCvhzw==
X-Received: from dycqb9.prod.google.com ([2002:a05:7300:fe89:b0:386:b61f:b88e])
 (user=wusamuel job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:7301:4902:b0:384:988d:6ec2 with SMTP id 5a478bee46e88-389e3680112mr970116eec.33.1796952849328;
 Thu, 10 Dec 2026 17:34:09 -0800 (PST)
Date: Thu, 10 Dec 2026 17:32:18 -0800
In-Reply-To: <20261211013215.2443888-10-wusamuel@google.com>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261211013215.2443888-10-wusamuel@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261211013215.2443888-16-wusamuel@google.com>
Subject: [PATCH v5 6/8] docs/procfs: Document KALLSYMS_QUERY_* ioctls on /proc/kallsyms
From: Samuel Wu <wusamuel@google.com>
To: Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, Alexei Starovoitov <ast@kernel.org>, 
	Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, 
	Eduard Zingerman <eddyz87@gmail.com>, Kumar Kartikeya Dwivedi <memxor@gmail.com>, 
	Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, 
	John Fastabend <john.fastabend@gmail.com>, Luis Chamberlain <mcgrof@kernel.org>, 
	Petr Pavlu <petr.pavlu@suse.com>, Daniel Gomez <da.gomez@kernel.org>, 
	Sami Tolvanen <samitolvanen@google.com>, Aaron Tomlin <atomlin@atomlin.com>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Christian Brauner <brauner@kernel.org>, Jan Kara <jack@suse.cz>
Cc: Samuel Wu <wusamuel@google.com>, kernel-team@android.com, 
	linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	linux-doc@vger.kernel.org, bpf@vger.kernel.org, linux-modules@vger.kernel.org, 
	linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Add kallsyms to the /proc file table, and a short section that refers to
the KALLSYMS_QUERY_* definitions in include/uapi/linux/fs.h.

Acked-by: Andrii Nakryiko <andrii@kernel.org>
Signed-off-by: Samuel Wu <wusamuel@google.com>
---
 Documentation/filesystems/proc.rst | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/Documentation/filesystems/proc.rst b/Documentation/filesystems/proc.rst
index fa7a468e8edf..442aae9ebd9e 100644
--- a/Documentation/filesystems/proc.rst
+++ b/Documentation/filesystems/proc.rst
@@ -761,6 +761,7 @@ files are there, and which are missing.
  ioports      I/O port usage
  irq 	      Masks for irq to cpu affinity			(2.4)(smp?)
  isapnp       ISA PnP (Plug&Play) Info				(2.4)
+ kallsyms     All kernel symbols (see text)
  kcore        Kernel core image (can be ELF or A.OUT(deprecated in 2.4))
  kmsg         Kernel messages
  ksyms        Kernel symbol table
@@ -1368,6 +1369,14 @@ Provides counts of softirq handlers serviced since boot time, for each CPU.
     HRTIMER:         0          0          0          0
 	RCU:      1678       1769       2178       2250
 
+kallsyms
+~~~~~~~~
+
+Lists the kernel symbols of vmlinux, loaded modules, and dynamic sources such
+as BPF JIT images. The ``KALLSYMS_QUERY_BY_NAME`` and ``KALLSYMS_QUERY_BY_ADDR``
+ioctls find one symbol by name or by address without parsing the text. See
+``include/uapi/linux/fs.h`` for their structs and errors.
+
 1.3 Networking info in /proc/net
 --------------------------------
 
-- 
2.56.1.987.g2ec0ab4260-goog

