Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796170559;
	b=aMVLvuZm5T6x9lxJMTtPCjXt3bm5g+Vc4HuAW+mccYYpYGkpeQhV7ZMGUyYJF1o5nJy+
	 FEuK8I/xiAZZoH3E/vAv7Pmjj7BPoEpKKS3f3BTSWeadUo5oQ/p0ZPjHq/jT4xdcrsYlR
	 YTdU703TGMuopTbQUW0DvX8YYParTH2LYNoxZbeCuZIc4BpextbXPfvsHiiqPRsEqCp+i
	 jtKqZEuQ+++mfJbk+H3Pe02/jKdGbNyQ+pHjhrkeZGMm68HVDsAGEA1QLx/GKgcVXxxr2
	 gdT7OA1LWdN8usqochQc2PzO9AY2OIknOXZovCh9xhPGOKoJJ9ZpJ58hn7EqamfLTZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796170559;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=htDCqT5lFJPQyG/9gK/5DwA0jchioCdhBA97W/vC7C4=;
	b=JHfRAobARDbHmFROALPPksNwgESsjoy3CeNcJ6Bvb400YtWQuUUUm0mRHVY5k3Gt18iE
	 4GytUA8TTu6WMQZCBinb1iMO0o0wL+hhnrCyCfWm/AVCsYAxgTBbDItkgRti8RNAyriOk
	 SLy038X+vrJ/QSk0IjTROc0CTf/M6734+tfKximGoLlIgV71Dtkaq4FPE4CHCElAji6x6
	 kZ0rATFsG8CXm0VTaIMTuaRK1KNeoehrYO/cECjEIgmGz+6eEwqUCmuymhXn/LnqQMrE5
	 duC88AnPI5lopntkz676EYDNYjf27GlMLmEZj7WfiGxDOuC8fgrR5k19+mSpIznLoXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--wusamuel.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=pkh8w2c9;
	arc=none smtp.remote-ip=209.85.167.200
Received: from mail-oi1-f200.google.com (mail-oi1-f200.google.com [209.85.167.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64FB8606A320
	for <linux-kselftest@vger.kernel.org>; Wed,  2 Dec 2026 00:15:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64FB8606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--wusamuel.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=pkh8w2c9
Received: by mail-oi1-f200.google.com with SMTP id 5614622812f47-57ea02bd004so3433392b6e.0
        for <linux-kselftest@vger.kernel.org>; Tue, 01 Dec 2026 16:15:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796170558; x=1796775358; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=htDCqT5lFJPQyG/9gK/5DwA0jchioCdhBA97W/vC7C4=;
        b=pkh8w2c9VfSTd9Wwr516OeDaZMFVxRbTLADA6KiB71EPZtxnAGqEgWG2VgmTOCuT8N
         WUGRuyo+BB7fXEx5JeGpsBmPVAR5Nh2qtK4n6lSALrVRUZlFtuVMcVCY/VioLiwxk7+H
         BtLBKHhcwXoYaUNBxC7iyRAkgOL5jja4meWj9a4VIZLXtdS7RinhdBkWNZZ0WemB6HCr
         e7pik4JrLwsCiEIdengXRGFpEZQXb8oS9dfRqRdd+d+lEqAqqRhnmcqNHOgV79Fm5MuC
         0a1j6NBf3EOEU+RiuQinBcqcMfxTBaRe6Kw2UxDpnNUmDQwplD11+m6021npPT6RkkvQ
         BPUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796170558; x=1796775358;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=htDCqT5lFJPQyG/9gK/5DwA0jchioCdhBA97W/vC7C4=;
        b=U6pwyY/3ivBM69U0w96TCVXnLQQ7QEMmFtR/LphP1Gqvt0IjBVs0AENpZ41GVbDqEI
         hQdXpXlsGw6hAnhqsZeuWWTFCRqwUWYIh+uy3TniyEU8RiDfN5pGFmGbTDDguipqqlqM
         nB9bO/gjqbK7JkmVm9iSwTYBc8oNz0vhWr/YbJ9aR0bcAcp2gKok7MCsi0Rldi6FJqRu
         SJ270BA93xiivgAA7dViXqinUbp1he7thGFkzKpBNT0lSa6ip0Y8gRtDj/Jo6KWIhVdQ
         v/yv1J0lYkz119MTou6hodfIyVdtbiRigqY/BC+2u2vj45vkXx/kmZ3ug2vXTxXKyhLR
         I4Vg==
X-Forwarded-Encrypted: i=1; AL+hErHodkxmGNJ+0uliSjCL3vgFPmdKIzindFSV7wlaE9ohfLaJ86PvL3eCrSGa/nebICADt4J7zhs4WbWE3udCzUU=@vger.kernel.org
X-Gm-Message-State: APuU4Z//UgGGmkOMa+6yy6XIAB97zirdCiqy1GnNfpxOZ2Ru12X1MiTJ
	F/qpgcgV4/eeAAmNZLW/2okgrBRXQEfvdphmEqQv+5xHK133oBAEIpgVp082paANpzpTujKJGw3
	h43E5pzhAJSC9wg==
X-Received: from oiya23-n1.prod.google.com ([2002:a05:6809:2017:10b0:564:6be:d013])
 (user=wusamuel job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:6412:b0:574:17be:1add with SMTP id 5614622812f47-57a09c0fbe9mr39225258b6e.14.1796170557651;
 Tue, 01 Dec 2026 16:15:57 -0800 (PST)
Date: Tue,  1 Dec 2026 16:13:48 -0800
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
Message-ID: <20261202001344.2721429-19-wusamuel@google.com>
Subject: [PATCH bpf-next v4 07/10] tools: Copy KALLSYMS_QUERY_* definitions to linux/fs.h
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

Copy the KALLSYMS_QUERY_* definitions from include/uapi/linux/fs.h for
the proc selftests.

Signed-off-by: Samuel Wu <wusamuel@google.com>
---
 tools/include/uapi/linux/fs.h | 58 +++++++++++++++++++++++++++++++++++
 1 file changed, 58 insertions(+)

diff --git a/tools/include/uapi/linux/fs.h b/tools/include/uapi/linux/fs.h
index f0a26309b6d5..302e74ed4c39 100644
--- a/tools/include/uapi/linux/fs.h
+++ b/tools/include/uapi/linux/fs.h
@@ -567,4 +567,62 @@ struct procmap_query {
 	__u64 build_id_addr;		/* in */
 };
 
+/* /proc/kallsyms ioctls. -EPERM if the opener cannot see kernel addresses. */
+#define KALLSYMS_QUERY_BY_NAME	_IOC(_IOC_READ | _IOC_WRITE, PROCFS_IOCTL_MAGIC, 48, 0)
+#define KALLSYMS_QUERY_BY_ADDR	_IOC(_IOC_READ | _IOC_WRITE, PROCFS_IOCTL_MAGIC, 49, 0)
+
+enum kallsyms_query_flags {
+	/* Match query_name as a prefix. */
+	KALLSYMS_QUERY_NAME_PREFIX = 0x01,
+};
+
+/*
+ * Symbol returned by a query. Each buffer pointer and its *_len must both be
+ * set or both be 0. When set, the kernel sets *_len to the string size
+ * including the NUL, even if the buffer is too small and the ioctl fails with
+ * -ENAMETOOLONG. The module name of a vmlinux symbol is "".
+ */
+struct kallsyms_query_sym {
+	__u64 sym_addr;		/* out - start address */
+	__u64 sym_size;		/* out - bytes to next symbol, 0 if unknown */
+	__u64 sym_name;		/* in - user ptr to name buffer, or 0 */
+	__u64 sym_name_len;	/* in/out - buffer size / string size */
+	__u64 sym_module;	/* in - user ptr to module name buffer, or 0 */
+	__u64 sym_module_len;	/* in/out - buffer size / string size */
+};
+
+/*
+ * Find a symbol by exact name, or by prefix with KALLSYMS_QUERY_NAME_PREFIX,
+ * in the entries of /proc/kallsyms, except undefined module symbols. vmlinux
+ * matches come first. A query_module of "vmlinux" selects the core kernel;
+ * any other name selects that module's symbol table, excluding freed init
+ * functions and pseudo-modules ("bpf", "__builtin__*").
+ *
+ * Each call returns one match and sets pos to its position, even on
+ * -ENAMETOOLONG. Start with pos 0 and use pos + 1 for the next match, until
+ * -ENOENT. Use pos only with the same query. Matches can be skipped or
+ * repeated if symbols change between calls.
+ */
+struct kallsyms_query_by_name {
+	__u64 size;		/* in - sizeof(struct kallsyms_query_by_name) */
+	__u64 query_flags;	/* in - enum kallsyms_query_flags */
+	__u64 query_name;	/* in - user ptr to name or prefix */
+	__u64 query_module;	/* in - user ptr to "vmlinux", module name, or 0 */
+	__u64 pos;		/* in/out - start position / match position */
+	__u64 sym;		/* in - user ptr to struct kallsyms_query_sym */
+	__u64 sym_len;		/* in - sizeof(struct kallsyms_query_sym) */
+};
+
+/*
+ * Find the /proc/kallsyms entry that covers query_addr, or return -ENOENT.
+ * ftrace trampolines and kprobe pages are not resolved yet.
+ */
+struct kallsyms_query_by_addr {
+	__u64 size;		/* in - sizeof(struct kallsyms_query_by_addr) */
+	__u64 query_flags;	/* in - must be 0 */
+	__u64 query_addr;	/* in - kernel address */
+	__u64 sym;		/* in - user ptr to struct kallsyms_query_sym */
+	__u64 sym_len;		/* in - sizeof(struct kallsyms_query_sym) */
+};
+
 #endif /* _UAPI_LINUX_FS_H */
-- 
2.56.1.911.g883d8bcb20-goog

