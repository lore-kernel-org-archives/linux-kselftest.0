Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796952856;
	b=TrJza4Xv7HcpCDux62zFogvqrwUSAvPkU+jDmz3BSzdqRayYKrHgXQC/VAc260fp0WHx
	 b02ofAAau8k8jyleRWk4i8U4f0XRDbbWF4B7j5mHkUapq41Sr0EUpTu/jkrjviAhQg9mx
	 ju9w2lzKU3BitbDmOX1Zn/bLuAatqTD7ropkZnHDLS7C30+mpP1ekxMiV/zuFuObSJuwW
	 +FYZGL1YpBfWzyP40jpLGfnjH4XRPr8vI3IrWA6NgYwcwnpgn2fZQpIT1RNFvNKpsSo3L
	 nFOLPSWbdKjRbPclOVDkUXYR8B/kUpk+UrDFqAYZddloF6zp6NegtT6dP0uXRbIsmxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796952856;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=/gHEIVIHZ3OypaPiU18oS0hEwe6WihCTiCKy0U+6uo0=;
	b=UQiKUBET63hqqol1z2ZJ4hp3GzFySqlTKbY/H722fkhTjq7XNAtZiJBZ2aJcftql90tg
	 rQu0oPXycUj/PNtRJyaie3alSyjIP35TYsM+Yeb+6ain/3PikFbRFBoaWHq0WHt2iQCHM
	 snXX4kQvowcXxOo6X3S6Hr4/JQyI14J6bqBAgpXJz5Y3cxtsjK/QzrvrJi2Li8wrkiD6a
	 FLvcYZpAanXC04Bq9ro2Q/iSqQLTysnoAZ0m3LZoI2o1PGpkSGYL8asp36zMgckq3p7YC
	 r3VlUelQJMdPCjDHVGHL/1w2ePP2+Zsy/ou3qkpgczTn8bdSj6BJ+pT2MltqBdWqpyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--wusamuel.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=dhqSvMwV;
	arc=none smtp.remote-ip=74.125.82.71
Received: from mail-dl1-f71.google.com (mail-dl1-f71.google.com [74.125.82.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48CBD606A334
	for <linux-kselftest@vger.kernel.org>; Fri, 11 Dec 2026 01:34:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48CBD606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--wusamuel.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=dhqSvMwV
Received: by mail-dl1-f71.google.com with SMTP id a92af1059eb24-1b5d5f27b91so437162c88.1
        for <linux-kselftest@vger.kernel.org>; Thu, 10 Dec 2026 17:34:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796952855; x=1797557655; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/gHEIVIHZ3OypaPiU18oS0hEwe6WihCTiCKy0U+6uo0=;
        b=dhqSvMwVSc5GyURnvDoljLpMCfYKCGgvO4FQ61sLFq0Ik3Zhw86HBYlRFAPqMuiwSp
         By7RZrMbTVe5SVu9sCQRVyxkJQ+rVi6SLH1Y1wW7dXOIotegHBAqA0Hir1u2i30ECD3j
         SA/dcKmKN495V/02o+8co6zvs7s9q9RrqYJ94MimbIb5qkJAKIw0m8DAVzypUVKQCMzC
         CNw1q/355kUVrDL7/yZe2FyKHOHKlwMu9xmvM76lIc7B9MEMf0LD3Mki/mpFlH1So976
         yrbkhu5B6RYwyoesrdMhlXLXiqagVxrbOAjXoPWPqITb4x+8zk/0qpxHfGXYCL1FK122
         K7Qg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796952855; x=1797557655;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/gHEIVIHZ3OypaPiU18oS0hEwe6WihCTiCKy0U+6uo0=;
        b=KqrZlGlmluCdSsuTAHp0swwkgmkz13tGAZocIBG3iwg58c+sUZa93WVz/WRChxCmYo
         rV34df+gj9N2nsTOm8y3aZAkk6/4hDVWMRi2z1TrWHRi7fTasmq9iW6sNv1Frq0czdBm
         V0t9idMDGhjOTlubhmsswyqxfzoU6MQ+fqH7S0kXZmcGZfw5K9d6EeFsOV050q4g5xwJ
         WcYRuATYNXSG7zy2DkDPoQLAQTi5beI0Agb0Hk8HKMrQNULRjeT8xykVlQwPoLGMCN/p
         IGiANjOfiJCbMuWcXftDY9qgr1BMgAv0Pom5m5RF+y4ToVcQ7lN8ZxoRwgy6WXoVgdBO
         J/8g==
X-Forwarded-Encrypted: i=1; AL+hErHDtdeAPZZneslGSm5t28VQMxsiIFZjQR3jnECUIH70vb/p9dzLU7f0125R+oG2t43EACfJEZyYn3Uhcq3Hl4M=@vger.kernel.org
X-Gm-Message-State: APuU4Z/BhOhSs6zzWjFYgl7/QjExg0j+V6YwJc7EBknBlSIFRKdUpjR/
	k5tuMq5Tq9NpVNJltjLfJfBEzitDJkKRH6Z/fm5TvktQroRbH6EQh4YQXcqPhXVJXQ/LKTPsgmG
	z2R9hcEx87JrIIQ==
X-Received: from dlbuy13.prod.google.com ([2002:a05:7022:1e0d:b0:1a7:17d1:fc4a])
 (user=wusamuel job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:7022:7f0e:b0:1b5:330f:6209 with SMTP id a92af1059eb24-1b614dc23a0mr1016231c88.20.1796952854846;
 Thu, 10 Dec 2026 17:34:14 -0800 (PST)
Date: Thu, 10 Dec 2026 17:32:19 -0800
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
Message-ID: <20261211013215.2443888-17-wusamuel@google.com>
Subject: [PATCH v5 7/8] tools: Copy KALLSYMS_QUERY_* definitions to linux/fs.h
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

Copy the KALLSYMS_QUERY_* definitions from include/uapi/linux/fs.h for
the proc selftests.

Acked-by: Andrii Nakryiko <andrii@kernel.org>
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
2.56.1.987.g2ec0ab4260-goog

