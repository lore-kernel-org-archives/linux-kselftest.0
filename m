Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796952822;
	b=qxbJjdjD28rDss4Gpn/rSX41jB3GFn3YcH4i8jaJi0eNXFmDEL16hmSsnp5GUplVND81
	 n34J+/F5cJzfF+XeaEAAT5gRVaiVOLif+sJ+ggfpG/0ogUocCZPPsRaaOtgU4K+cTg8zx
	 pErTcUlJEi9DrSv072HM4K+dH+nwDHCw/PxxhcbvkJj4Wf3l/6Zy5PH3ZxwPhD11iQyug
	 Y3KV6bkw/eERlhqZ1NFRUGmrMrWHsdW5ocALMcvdswvao+cIrOrop1cfJ2R0cIQYLTPwb
	 k0eIytDPta+tPFk3bk1c19E+Dqd3+n976XaJmykM14HA0fpUv3gyXH00UFWC9WNv7gQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796952822;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=EDmLR4qbV9OvWwWS6a7HXv1xZ3EKXmasCphBRIV1cRU=;
	b=IEFvFEGKSkwJO1r7U2TXUwWuVw7R66QIk3KABfWiMD9EYJApMrMoUlgiIQjySwxjp0uq
	 yS+BsoySqjaQ7LaPKr6cq28zp6zS6Vwvbmcm0QTidHWVwbltZis20Bgdr8kwiIP6HU4cm
	 3XFJsUkOewLQ52+8gQGRqkxZbThMwIx1gro0RBYGyCxViJq0mXGgPgcIF6ZNRRDTeIuGH
	 U2oKUFfRefQouF04V8dWYDiKDdW1qrwWshYFtYx4l4svZKwPdG7oBT2FEPpsbXPCS/tFn
	 YlGCM3wcMqU0+9/T8Kt6s1Ypk4UTBTJQT8tyJUj1en3sy6TygZrfW/Ce6B99Aaf0gjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--wusamuel.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gVwfyV75;
	arc=none smtp.remote-ip=209.85.210.69
Received: from mail-ot1-f69.google.com (mail-ot1-f69.google.com [209.85.210.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D592A606A325
	for <linux-kselftest@vger.kernel.org>; Fri, 11 Dec 2026 01:33:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D592A606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--wusamuel.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gVwfyV75
Received: by mail-ot1-f69.google.com with SMTP id 46e09a7af769-8643c9b5b74so457441a34.1
        for <linux-kselftest@vger.kernel.org>; Thu, 10 Dec 2026 17:33:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796952821; x=1797557621; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EDmLR4qbV9OvWwWS6a7HXv1xZ3EKXmasCphBRIV1cRU=;
        b=gVwfyV759yjniNvE8EpawJkwFJnTvdLUJnFdEKWN9HFrKlLWScuTxBBm87sD9w6DYZ
         dHEgoGzNx2VR3OR/7NeKaEDVUEPJFDDEkRhMJSndbZ04uEz5rrPb8KIrpQUNynMhI5Hb
         D7+FLtPEFk9sU5XenyuWGS65sZjSxVa/TzFVKBJ7llmhNTvCnK1/c8HbJGa+aSoWc/gH
         llVNXuGizMfReZMm2x8iZ76sqwrOtNrGnSGOJ3Z/HbWIUGZV7MeIMWs+R6sc6lRaPIsd
         NUt+ZhZqChygdpNFu3PT2JhZyvrtZdxyjcQPmYQmNtV7iRC3+hg/CLaoPgPu4lRjnYTT
         BtlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796952821; x=1797557621;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EDmLR4qbV9OvWwWS6a7HXv1xZ3EKXmasCphBRIV1cRU=;
        b=YgK1akWSLxmZSupKBHBwFdDNtYvUXoj4AUWBKdFUC1ox41rzIrxmuxGhqvuBgHXhBo
         L3WyBb9YVpW0My+tfsNlMpot39htKr205pq1TFLaCPe2lNpK7V7c+sQOSZvZmtMbdoZS
         xH5SjFvho0aja0ubKAz/vuJDzlIY6UeJFsOh3e0bqg8TfAsK4giPPOL6/GMDP0W6npCR
         32n7BvfenMC3NuuG9y4uXbH1+VqVu4FWhMf5ZlAmpfnALxme2pt67ZnGe3/CRkBjNMsK
         xEwlG8Ck7d2EHGsKmuU7ar5eDfBGmbZxeq8DkjjhzLB0Da96CMKVjhRokGE1DxOvHr/4
         xsZw==
X-Forwarded-Encrypted: i=1; AL+hErGTeCCfO9PQ4cp8S5qg7i82mjgRdbY55ZqHVA3TiriPrYaSnnZQV6WpQbag3Vxa9YvnTO9x4b0pGoUzVbR6E7s=@vger.kernel.org
X-Gm-Message-State: APuU4Z82AtVTvD61VXzQXJl15ZeNN+Ql0o9YT9EXrLdloMh0Nk/ruFrk
	Fb4Z2I+ctA3i7GiYVT9x1hW9tpwbL+CIp5jUXyLaqpBpBdJAw3u5XvRNEL3fV9gYlg4Fk9azlrn
	QieJbOcc62K75Uw==
X-Received: from oarb10-n1.prod.google.com ([2002:a05:6870:c04a:10b0:494:a4d4:8e0b])
 (user=wusamuel job=prod-delivery.src-stubby-dispatcher) by
 2002:a4a:e90e:0:b0:6f5:a96d:cbb with SMTP id 006d021491bc7-71c4cf2f912mr857988eaf.45.1796952820732;
 Thu, 10 Dec 2026 17:33:40 -0800 (PST)
Date: Thu, 10 Dec 2026 17:32:13 -0800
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
Message-ID: <20261211013215.2443888-11-wusamuel@google.com>
Subject: [PATCH v5 1/8] Documentation: ioctl-number: Add PROCFS_IOCTL_MAGIC
 range 0x10-0x11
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
	Christian Brauner <brauner@kernel.org>, Jan Kara <jack@suse.cz>
Cc: Samuel Wu <wusamuel@google.com>, kernel-team@android.com, 
	linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	linux-doc@vger.kernel.org, bpf@vger.kernel.org, linux-modules@vger.kernel.org, 
	linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

PAGEMAP_SCAN (0x10) and PROCMAP_QUERY (0x11) use PROCFS_IOCTL_MAGIC.
ext4 uses the same numbers on other files, so mark the row as a
conflict.

Suggested-by: Randy Dunlap <rdunlap@infradead.org>
Reviewed-by: Randy Dunlap <rdunlap@infradead.org>
Acked-by: Andrii Nakryiko <andrii@kernel.org>
Signed-off-by: Samuel Wu <wusamuel@google.com>
---
 Documentation/userspace-api/ioctl/ioctl-number.rst | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/userspace-api/ioctl/ioctl-number.rst b/Documentation/userspace-api/ioctl/ioctl-number.rst
index dbe462040999..fbc3537fc9ee 100644
--- a/Documentation/userspace-api/ioctl/ioctl-number.rst
+++ b/Documentation/userspace-api/ioctl/ioctl-number.rst
@@ -248,6 +248,7 @@ Code  Seq#    Include File                                             Comments
 'f'   00-0F  fs/ext4/ext4.h                                            conflict!
 'f'   00-0F  linux/fs.h                                                conflict!
 'f'   00-0F  fs/ocfs2/ocfs2_fs.h                                       conflict!
+'f'   10-11  linux/fs.h                                                conflict! procfs ioctls (PROCFS_IOCTL_MAGIC)
 'f'   13-27  linux/fscrypt.h
 'f'   81-8F  linux/fsverity.h
 'g'   00-0F  linux/usb/gadgetfs.h
-- 
2.56.1.987.g2ec0ab4260-goog

