Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798267263;
	b=rKJ57gFwMeJGUuv6gxaXlqGAHVngXjrD/DQnmO1EXfq2+1LTi+e0hMzUFWc/NmJ5mtLk
	 L7Kl5eWHlQLqMn20bK1Gcu1mysse5Iz83J81Hhy1WVNUjwJNNccXHz+I4z9zdgwDIvFr0
	 fF+iqDqEnbaCaZnRhCWN0VvxHfoXKB46Rhjw2R8hqp1Bn/ahdyQcp9uNvVfhPIbKieLIn
	 oLq/T7AF8vNPsVzfI5GL6YkY3RRieG+DAg6sFUX8dHANlK/1NoenIDD/sMR0LvWDblSjO
	 wmF57WEr3J1qxXLn4N96cJwLwWz6uncZ1KfyV6JEDJWxC/M/AarTJ0dGhQroJU6ldSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798267263;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=J83Orb5Jf6dcg1VYTOE+nKSsTKX5+N5MKWNaGirjkto=;
	b=4IM0ZII3xPWGNZqBCzW/LoG+gytyGI+pX5P2ebh6o6nsXmoIyQt9oDSey2vOHrL2MWiJ
	 rK4Va8p11qcvQ/Qrj9t97ga6c6t0CFqAQJwN/epuIJHIcqr0ze41c7jEAv2wc8ZjmHTVo
	 ncIxsxLrf/kBlhftx090HQ+plthMRxbkzkYrf/vOp//zHOn0RfIn0b0KG0B79GrODvlk6
	 1tkufl37xAE4OPu17h1uyFNy6H7oEpOLKTbvXn3Pvj6huDXqjMN1JgGaO+kaXdubSrPGK
	 B2pjooewClw9AFbDYZQfDvWbfVXohVaaBoXCRtLiuYz0Kj0fUMJxQzA1PKb+eW2dMGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hw0XtrP0;
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C545F606A320
	for <linux-kselftest@vger.kernel.org>; Sat, 26 Dec 2026 06:41:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C545F606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hw0XtrP0
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f720af013eso25157645ad.2
        for <linux-kselftest@vger.kernel.org>; Fri, 25 Dec 2026 22:41:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798267261; x=1798872061; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=J83Orb5Jf6dcg1VYTOE+nKSsTKX5+N5MKWNaGirjkto=;
        b=hw0XtrP0jj3M+5Z8xckcH7IGp6wUjaIuponMK1g+KUg92q0lSOGLHn5a47tlkcY/z9
         iDTLT0nVmbKoTQz+bqsRmX+unfvosQprNKpzCXK1AhMedCYveEEw2CJQNyfGUpU6+pGD
         vd4T1oX8hHn1PpqCzZChN6EA/yqOM4r5DKQ+116uuhHhiGcWHWvBGKZbzli1UuYYuJwc
         Fvx5W8W0VMOsdj2djS0q9cRgueXDy54Dywk+3FiEg3g9FBsOmagXkbYRkghBitNGDSRN
         4sZZggspvujiCyxUNX5PCYKJJjFAyLHXKHsmnrpnd6vRxpM74A1NopGWogHTJuK5DJq/
         m1AQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798267261; x=1798872061;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=J83Orb5Jf6dcg1VYTOE+nKSsTKX5+N5MKWNaGirjkto=;
        b=BSP02Gwjfoz1y9VXX0+TtHLiz0CONJkJn4bRhUd153UQNKA0hmfYUVj2Z1NXpJr7xr
         ppS32AaCEUQjka697TK0BQuQsF0zMhTrriFoqlnJoGCoAoTUd8B0/07PL8DaG+VRqTSB
         vWw0lAjmdbzoPXSG1icnJQhKykwZiPzh+ZLLbvVfXmRUws84drBx+mRgyLobX28sDFvk
         M7IgGk2rJR7vey1MV6GpsJ5ZNMJW8CZFC0vB4KarLlITTXEY28YdGln5bbE0LoUKNbfy
         25/7hJ1YWiaRuoDeWHmJrxwT7mWpiBslQYE9f3iyJGXg0wl5QPP07oDBR67MmMpz71+O
         qvdg==
X-Forwarded-Encrypted: i=1; AL+hErEpUhFRFawMuRnGvVl5QiWByNG8x1hwoFwUFh6RmGoyDsK33E4sIxQ1pPPpSHX/UGzs0Mhe6qUiAWqQrKKYG78=@vger.kernel.org
X-Gm-Message-State: AB4q+uGtegGWCIOpihSYvQvShmh5tGmsEtbOHRHGIOdsCjbaTPJ3G3DX
	1XFckwDEAveCdg4aEfbECZb7vrVA3aDDVgVjlp42dzj5dfVPi88L8bBG
X-Gm-Gg: AZFdTZfjLgshDguS9Hw6n7sbGMZBJXRStD0EZpxdxV+/xpCLVAvM+gZSuAA2KpUhI0y
	okRdLJ3k22whp622YtwPcE6eX5S4epsyzQngvn2x80U81a4MECHpJyC2zc2mUdk55ExHJhqjhvU
	F+ucFTNQWODg5eWANNrgAwYL6wx7cMC+jUqGENKlwK2gJfogjTwdBzDf3GUV1a3+qKh1Uu9C0Mw
	IluErlLeI8PIUtxwe53HqWhaEmjVV8m+1BQ07HOOTAuxoMAdg2cZJFQEebLNa2VAOxt6eWjt8Rt
	TPOyh1Ya7RL0kJG0YUh+V7pU0nB2GGVYoqFu+mSIwLOtD6RPl63jNox2ZLXhaL40GBM4pEZMnw+
	hQm+RmL8XihstWa8dCY9DGatlKcLjE3U6MKnSU6Ucsyx+LiE5bfZe/ypCPICC5hW36X/m+EWUHo
	RItuWWjGaiwDSwz4LMN1xe5pTLtvA6ShIX5B2vlODJrdFDap/bLOBvC6zfNiLiRvx5bLwcUay0h
	+RZ2LABPSr9sVajhr1BGDIW8NAoHfxVcj3viviKJxZlFAfyeddFsBXOHEeteXkE/CWOIg4B2BGP
	KsSlegny+8eyX1eg0UDyd8FI01jV7NM/VlkO/LOy3Q8UTtXdh+fTR5ai/tNz/ljnbNzj4TWBwK3
	koTRN7hoo8yvxZ4gPg1sE
X-Received: by 2002:a17:903:2cb:b0:2f7:1f0c:8fdb with SMTP id d9443c01a7336-2f77216027cmr101387645ad.62.1798267260603;
        Fri, 25 Dec 2026 22:41:00 -0800 (PST)
Received: from zhenzhongw-System-Product-Name.tail07b66e.ts.net ([188.253.121.157])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7b3cb9493sm40953315ad.27.2026.12.25.22.40.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 22:41:00 -0800 (PST)
From: Zhenzhong Wu <jt26wzz@gmail.com>
To: bpf@vger.kernel.org
Cc: Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	John Fastabend <john.fastabend@gmail.com>,
	Quentin Monnet <qmo@kernel.org>,
	Tamir Duberstein <tamird@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-api@vger.kernel.org,
	Alejandro Colomar <alx@kernel.org>,
	linux-man@vger.kernel.org
Subject: [PATCH bpf-next 1/2] bpf: Expose expected_attach_type in bpf_prog_info
Date: Sat, 26 Dec 2026 14:38:46 +0800
Message-ID: <20261226063847.400359-2-jt26wzz@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261226063847.400359-1-jt26wzz@gmail.com>
References: <20261226063847.400359-1-jt26wzz@gmail.com>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

A process reopening a pinned program may need to attach it without
access to the original ELF object. For example, a regular kprobe and
a multi-kprobe both report BPF_PROG_TYPE_KPROBE, but require different
attachment mechanisms.

Expose prog->expected_attach_type through bpf_prog_info so userspace
can determine how to attach an already loaded program.

Signed-off-by: Zhenzhong Wu <jt26wzz@gmail.com>
---
 include/uapi/linux/bpf.h                               | 1 +
 kernel/bpf/syscall.c                                   | 3 ++-
 tools/include/uapi/linux/bpf.h                         | 1 +
 tools/testing/selftests/bpf/prog_tests/bpf_attr_size.c | 2 +-
 tools/testing/selftests/bpf/prog_tests/fexit_bpf2bpf.c | 2 ++
 5 files changed, 7 insertions(+), 2 deletions(-)

diff --git a/include/uapi/linux/bpf.h b/include/uapi/linux/bpf.h
index 4cc342c8163a..d88261897f85 100644
--- a/include/uapi/linux/bpf.h
+++ b/include/uapi/linux/bpf.h
@@ -6919,6 +6919,7 @@ struct bpf_prog_info {
 	__u32 attach_btf_obj_id;
 	__u32 attach_btf_id;
 	__u32 owner_prog_id; /* the program that has the code, see struct bpf_prog_entry */
+	__u32 expected_attach_type;
 } __attribute__((aligned(8)));
 
 struct bpf_map_info {
diff --git a/kernel/bpf/syscall.c b/kernel/bpf/syscall.c
index 53b4d5c840fc..800e7548bdfa 100644
--- a/kernel/bpf/syscall.c
+++ b/kernel/bpf/syscall.c
@@ -5468,7 +5468,7 @@ static int bpf_prog_get_info_by_fd(struct file *file,
 	u32 ulen, len;
 	int err;
 
-	len = offsetofend(struct bpf_prog_info, owner_prog_id);
+	len = offsetofend(struct bpf_prog_info, expected_attach_type);
 	err = bpf_check_uarg_tail_zero(USER_BPFPTR(uinfo), len, info_len);
 	if (err)
 		return err;
@@ -5479,6 +5479,7 @@ static int bpf_prog_get_info_by_fd(struct file *file,
 		return -EFAULT;
 
 	info.type = prog->type;
+	info.expected_attach_type = prog->expected_attach_type;
 	info.id = prog->aux->id;
 	info.load_time = prog->aux->load_time;
 	info.created_by_uid = from_kuid_munged(current_user_ns(),
diff --git a/tools/include/uapi/linux/bpf.h b/tools/include/uapi/linux/bpf.h
index 4cc342c8163a..d88261897f85 100644
--- a/tools/include/uapi/linux/bpf.h
+++ b/tools/include/uapi/linux/bpf.h
@@ -6919,6 +6919,7 @@ struct bpf_prog_info {
 	__u32 attach_btf_obj_id;
 	__u32 attach_btf_id;
 	__u32 owner_prog_id; /* the program that has the code, see struct bpf_prog_entry */
+	__u32 expected_attach_type;
 } __attribute__((aligned(8)));
 
 struct bpf_map_info {
diff --git a/tools/testing/selftests/bpf/prog_tests/bpf_attr_size.c b/tools/testing/selftests/bpf/prog_tests/bpf_attr_size.c
index 559e4aa5f56d..2b58c6fea011 100644
--- a/tools/testing/selftests/bpf/prog_tests/bpf_attr_size.c
+++ b/tools/testing/selftests/bpf/prog_tests/bpf_attr_size.c
@@ -93,7 +93,7 @@ static void test_prog_info_tail_zero(void)
 		BPF_EXIT_INSN(),
 	};
 	struct bpf_prog_info_fake {
-		__u8 info[offsetofend(struct bpf_prog_info, owner_prog_id)];
+		__u8 info[offsetofend(struct bpf_prog_info, expected_attach_type)];
 		__u32 pad;
 	} info = {
 		.pad = 1,
diff --git a/tools/testing/selftests/bpf/prog_tests/fexit_bpf2bpf.c b/tools/testing/selftests/bpf/prog_tests/fexit_bpf2bpf.c
index d2f2dcc0f2e1..648a38ce1f70 100644
--- a/tools/testing/selftests/bpf/prog_tests/fexit_bpf2bpf.c
+++ b/tools/testing/selftests/bpf/prog_tests/fexit_bpf2bpf.c
@@ -538,6 +538,8 @@ static void test_fentry_to_cgroup_bpf(void)
 		  "bpf_prog_get_info_by_fd");
 
 	ASSERT_EQ(info.btf_id, 0, "info.btf_id");
+	ASSERT_EQ(info.expected_attach_type, BPF_TRACE_FENTRY,
+		  "info.expected_attach_type");
 	ASSERT_EQ(info.attach_btf_id, btf_id, "info.attach_btf_id");
 	ASSERT_GT(info.attach_btf_obj_id, 0, "info.attach_btf_obj_id");
 
-- 
2.43.0

