Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796170552;
	b=Vmqux+fp7aJVKdAXa8OBcXBjzPL9Y6Jdn+XXWOh62KYfwkPKVGjGjro9Lhhdd5T272ub
	 kKJRAYRVHwwHNKbk0YxXTBcAMgGkaEdJau2qL1xjQWKAaBnEa953ZkJTnCl3Ot77khr/o
	 +0GDZ8RISlBY4GySKtCN9hVZuL4Y/mG1i1ca2xjmC2O1M9KYOiYXnuZFe9oJ6bXGpS0KY
	 ZTkiynfCaHDzWxKoka+9qvruV1plSsz4IB0nha0BuoQJYhPZtlA0QOn2Xy6/AEzGRro9p
	 LFAwFwamyXbGnF6LZOArLZMOaQCvntgLI0jFINV9HUPxNak51GfHajghGpt12Nyh+mg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796170552;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=edz+Do09U8abd451WrrGqkK9cEWm8Wuj8wEhZ+4u9zA=;
	b=u/KMTsl+fbiQXV5ACFz4SnkSyqYTBDnWdNqxp7Ja97UEUvRe5S6UtmYGDyBmVM4sIrDz
	 nl4k6cnE+Cn4RULf0vhZuQLHKQEwCX8PPGAFUuMSL+dCpynbSzyW/yaweKz07nauvu5hP
	 frXqs8h+1nMF0uNLjG46M8Ns1J7dDkeLjISgyLFaSMfxfdA8noBHhnI/a7WDxf/iK0r73
	 wC2oXizbJqb1w9TeLhn5SRHu7POd3rTnvGsjirW4bT4fpb1eL3ezhjuZMz8RoVuVngwmi
	 cyn6C8UVwgCBdAjI8Qv2sTtwUuGw+n0wMGQc3MGkL6eOpSjz/xf/AXKRYu8GCEJwCnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--wusamuel.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=VVbrqLD0;
	arc=none smtp.remote-ip=74.125.82.198
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B431606A31A
	for <linux-kselftest@vger.kernel.org>; Wed,  2 Dec 2026 00:15:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B431606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--wusamuel.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=VVbrqLD0
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-33713e5e6daso18228959eec.0
        for <linux-kselftest@vger.kernel.org>; Tue, 01 Dec 2026 16:15:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796170552; x=1796775352; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=edz+Do09U8abd451WrrGqkK9cEWm8Wuj8wEhZ+4u9zA=;
        b=VVbrqLD0MK9ru6SJei9kIDl8a1PF9FnSlCONofcGvNcWGMIYk9czeMRXKfaNYjNRAb
         2Y/PcB18Zs95QqfNcReBvwPNOQ4w0TNPGp+ROdwXtwCoUUAbs3AOgBUE6QxnYivM3f1+
         NoXAVb/XVRv8qK44e4iJCTEmXiuSl54sxdahEUTpL0FLF5sWitXoaTzG7I2TM7aYDyWn
         GpzWiIg0f0e8SYtag0NTgn6o4bwIcGVWvJE2yIDesi6JMpwkB6rcsXz4fea81KQAcm8/
         iukP5ASEsdilUoAKcEslotX9MKK3rRsafFZFk2iiLD+y8FRmEbDpv55v/OUmqihSubxZ
         H3Ww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796170552; x=1796775352;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=edz+Do09U8abd451WrrGqkK9cEWm8Wuj8wEhZ+4u9zA=;
        b=E3cs+t5bLe3Ey+lyKM8maB/PZ7X5ZKqYywptVbS2T8WXOtg2RIRcttsrLvegd2kNfb
         qIaB9QiHpbiul9xKAJmfooDo2GuByL6bHzdB/nX9oaKw/3zoPd0Y0DFd1NbkZ0N4CncI
         XbtJkubHhKl5IvvaZocr6COysQmK1jIv4PyrdnGhHS9E5u18Szf4mZfkkdhi71YZ9qND
         HXIHd5UG+pape324TIl7GHuxrKjhr5OQkD4DayYK7HCiWIO/xP59Zqp5DTTiYN+WW0V+
         ClroKd+NC5ENvqgizwREdcUgVcyCVUVBwlxFBMaSk+mhkIagobVdOhjUF+FZvetDtTRj
         THww==
X-Forwarded-Encrypted: i=1; AL+hErFGXr0ca6DrBIs+aBeZfVQUhjm5CcDecPAfuvWQagEO9j/DKoashC1RXQSYE8+8Zebo9n8IdOT7GetOLlk44pM=@vger.kernel.org
X-Gm-Message-State: APuU4Z8oOUFauLwAtbLlQjleLgSDTEEZdngsCOmYjk64WneeVdDkesqo
	+SYMQjHzYhSD/UQkK5WWfAwE6Gz382Y7T4qQWCYm69E6noYBqcLDAKG8wYVro//PQaffjjnq3Le
	N5N/Ei4hDGCFQ+g==
X-Received: from dycnr5-n1.prod.google.com ([2002:a05:7300:e9c5:10b0:386:cb22:2e5e])
 (user=wusamuel job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:7300:8816:b0:385:5b47:8aad with SMTP id 5a478bee46e88-38570451daemr40037410eec.19.1796170551171;
 Tue, 01 Dec 2026 16:15:51 -0800 (PST)
Date: Tue,  1 Dec 2026 16:13:47 -0800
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
Message-ID: <20261202001344.2721429-18-wusamuel@google.com>
Subject: [PATCH bpf-next v4 06/10] docs/procfs: Document KALLSYMS_QUERY_*
 ioctls on /proc/kallsyms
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
	Alexander Viro <viro@zeniv.linux.org.uk>, Christian Brauner <brauner@kernel.org>, Jan Kara <jack@suse.cz>, 
	Nathan Chancellor <nathan@kernel.org>, Nick Desaulniers <ndesaulniers@google.com>, 
	Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>
Cc: david.laight.linux@gmail.com, akpm@linux-foundation.org, pmladek@suse.com, 
	Samuel Wu <wusamuel@google.com>, kernel-team@android.com, linux-kernel@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org, linux-doc@vger.kernel.org, bpf@vger.kernel.org, 
	linux-modules@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	llvm@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

Add kallsyms to the /proc file table, and a short section that refers to
the KALLSYMS_QUERY_* definitions in include/uapi/linux/fs.h.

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
2.56.1.911.g883d8bcb20-goog

