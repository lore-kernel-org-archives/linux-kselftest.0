Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798666477;
	b=jEaPEWanJAKsbzP4LwgnW6sebBUyjU8wGZdDkRRuMYHMKHO6Ri+ILukV9kK6CQsRpZt/
	 v1BPLi11g9TouSSosrqXlBMYMij6xwKPwUoM2OVrpAUjLytK2oBn29wzIn2TgdoX7PIBY
	 r2Y0EEDaUKUrYw+BpRGkgqwVQ4PWsrQ3B7rvk+csnWxH4Fo2jLvHDOFA/Q+SV1uJy3Ccu
	 NMZanTlQ2ZP2O0Q9M9xBV1PVNUHrvTlFMD1b7nf4T6pnDh0pwO1ZtPbYhjAvN1vWETuJR
	 BTfQNRkCWecLDsgH/Jtc23XzEEkiPSchFfzkv+Ey4Wn8d/Uf1Z8pK7B+65SjNKgbeKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798666477;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=O9eijXKMzUXUW83nAcsGmyGTAFMyG5gsvt+Tfxy+YaI=;
	b=qvwECmlKS4IP+XFUShg57mN+1KnrUzU7yGVe7hLv3ouxtxrjC7iYUqfTzTr1jKXVQ1cA
	 ANS6PA+IaT7I426xELZn685sqBqwZP3d8W9W9HuX5GeIpj8Y1W27Ptv6pCTLnWtc0I/mB
	 yACIxWtmwBFj19CItcJ0SvgF/klX72BQnNSve6zQL8+uEuJlo2nc5XBWt4CteXRzdkOyA
	 55j+zV26pCUVzg1r2d0jY/uqfAlArqSyBkqCb+YZL6kDl51d2jNd/FZROsfD6i59lqZoQ
	 Cay83iNHcE/MpWTciV/e2bJF744Gj/DzZo+xVE2zk2xGEpyn2eO0yXD486pIdf5dSJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A0YmN28f;
	arc=none smtp.remote-ip=209.85.222.178
Received: from mail-qk1-f178.google.com (mail-qk1-f178.google.com [209.85.222.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EAC3606A68D
	for <linux-kselftest@vger.kernel.org>; Wed, 30 Dec 2026 21:34:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6EAC3606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A0YmN28f
Received: by mail-qk1-f178.google.com with SMTP id af79cd13be357-94b0361b7cfso722216785a.3
        for <linux-kselftest@vger.kernel.org>; Wed, 30 Dec 2026 13:34:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798666475; x=1799271275; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=O9eijXKMzUXUW83nAcsGmyGTAFMyG5gsvt+Tfxy+YaI=;
        b=A0YmN28fRuLmkgwMRNVFSr9Ykq0gIeko26PEfv0xnJdesskQTR0p/2gfBa6LIxKq80
         otTVp9xnW+h0JgPzCOtfdDf5egFb7sc3uKS5/uyd7wZvkuZtB8vvxof7MujC8bsUxE8b
         BTm1a0qvX+F64PEcVvkfy4cawQEnjFqJIJuoo3dry0m8ZR4Nq3aDm0drpAclzX7qG6gn
         4Nng/YWkk99fPu1HWhmY/Svn0iWVHIR54N+UMuMmNqgKwC0bG/E4UiXzJsiCPD4byWiN
         /sEkVmn6j51k5HzxVyD8lNOGKotZ4joVnep0hgPOZ2mHz1AQylG7eXQEr+qu1P292Eim
         GqOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798666475; x=1799271275;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=O9eijXKMzUXUW83nAcsGmyGTAFMyG5gsvt+Tfxy+YaI=;
        b=gu4CuLwYLxMi1poq5iZeWf7zo1BhZo/s1vxn0iQFMhar/yeNvQ9EW59b5GyeFfR4+8
         1XUclz94wvIeRnF5G/EX38cThNRoJJrRIof8iChew275zie0yE/OZprS8MMFbHbtfpE5
         NBdn2gcsikSsf2m5uJsdotwnc+e3iHnQUnZcB+Z+JvZhyoTNrcxYugN4Sx2rYizUyESf
         BEJ5dsLRfWu0gsmt9TJnZfkFzQV671jCwzKCmVY+2tBMTtKDaiIpwoDZd9IsSk19cRyV
         MLOEBlHCbrRt8pPb2GObJWfvjzoyzNAVWPUArKjmueu5cRAH3QqyDPy97D/oo9NjmU30
         +8HQ==
X-Forwarded-Encrypted: i=1; AL+hErGZZFFrQRUAXMWAmDZIlPAnSwzQfK4uPq456rfpoAjt+fZTaDLSeOFnS6fHpYZqxnWYqAL7djrSl+TngV4rKbU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHeRfkmrG7UxZ3LD8MR55qBD1kOJBI8VZz34VonCUqEL2hgIoaE
	ebhrwqCFS99hnG6oWknuVcSC6G9uQ1Qud+FWWaVW7I2Y89D0Xx7ux4nJ7C9thg==
X-Gm-Gg: AZFdTZfhxRhNt+LwqhUCvE0/xsNMMHSrz7tHNKERG3iAGmxlh3RVS2T3lb2ZZDxVOhD
	a8fjDoxWOsmFISqG2MD2WBL4FUAqMU3vPmMpUi4k/9bX3uccfPcWbqqtG82X0OemoJHf++UKZ4o
	ToOAR8gym6eJ792M+SeRZKCa5BTP6HD6LVvlTZ4/Lv8thkhZSKpUO8c2htL1+1v3T0GGrQyqslV
	rqcFUrtSKk2QYHOWJtaJn8C9U1YCsODxSlqdrwpJBnNUeC9ecm/Fu/SWxWqw931R0Cyp6X+WLKP
	jnxfWXwbCEKNnFtU4153z/hca9Z0zq71VYc7R/pOyEbdYUTKROGux2uH/zUJvyDIcyPuamZfs6R
	rJGSkHhsmd6KlBWRQxatZJnOwhZNOgywNe8d7okAJQ9tRi97o/XJ1Kqo53SDYopEQjKSFO9gNex
	l/nnI77Tdqkp7/Fd3nr4UvkC0j4GLvJMmKRA/ZOIKeWiD4VQN1xATwkQQn8gIN0EpGMbulWUAKP
	p+bu4C1vFeofLkuOcfcs5WR7OMnX/1WeuzP0v87nE/KIIBFE4SrMRINHBeGTnzxf5e7Qoorss/b
	fTvVZyKAH5o7p3E6gU0IlYI9hIR4qZwkHQwylPaknQrZbeDEpE+gFw==
X-Received: by 2002:a05:620a:a501:b0:94c:9869:262e with SMTP id af79cd13be357-9562bc24616mr3827654385a.79.1798666475326;
        Wed, 30 Dec 2026 13:34:35 -0800 (PST)
Received: from [127.0.1.1] ([187.15.141.74])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-952f9580240sm2581754985a.40.2026.12.30.13.34.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 13:34:34 -0800 (PST)
From: Nicholas Dudar <main.kalliope@gmail.com>
Date: Wed, 30 Dec 2026 16:34:17 -0500
Subject: [PATCH bpf 3/3] selftests/bpf: Test that kfuncs writing to an skb
 dynptr unclone the skb
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261230-bpf_crypto_kfunc_skb_unclone_20261229-v1-3-cf9b6eb8bce1@gmail.com>
References: <20261230-bpf_crypto_kfunc_skb_unclone_20261229-v1-0-cf9b6eb8bce1@gmail.com>
In-Reply-To: <20261230-bpf_crypto_kfunc_skb_unclone_20261229-v1-0-cf9b6eb8bce1@gmail.com>
To: Alexei Starovoitov <ast@kernel.org>, 
 Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, 
 Eduard Zingerman <eddyz87@gmail.com>, 
 Kumar Kartikeya Dwivedi <memxor@gmail.com>, 
 Martin KaFai Lau <martin.lau@kernel.org>, 
 Vadim Fedorenko <vadim.fedorenko@linux.dev>, Tejun Heo <tj@kernel.org>, 
 Christian Brauner <brauner@kernel.org>, Shuah Khan <shuah@kernel.org>, 
 Song Liu <song@kernel.org>
Cc: John Fastabend <john.fastabend@gmail.com>, 
 Martin KaFai Lau <martin.lau@linux.dev>, 
 Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
 Emil Tsalapatis <emil@etsalapatis.com>, 
 Ihor Solodrai <ihor.solodrai@linux.dev>, bpf@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, Nicholas Dudar <main.kalliope@gmail.com>
X-Mailer: b4 0.16.0

Check that a tc program gets bpf_unclone_prologue() if its only packet
write is bpf_crypto_encrypt() or bpf_crypto_decrypt() with the dynptr of
the skb as destination or as IV, or bpf_cgroup_read_xattr() into the
dynptr of the skb. One test passes an IV that is not in the skb after
the destination, and one reads through a packet pointer after the call.

Without the two fixes the four new tests fail. With the first fix, only
the bpf_cgroup_read_xattr() test fails.

Signed-off-by: Nicholas Dudar <main.kalliope@gmail.com>
---
 .../bpf/progs/verifier_kfunc_packet_access.c       | 155 +++++++++++++++++++++
 1 file changed, 155 insertions(+)

diff --git a/tools/testing/selftests/bpf/progs/verifier_kfunc_packet_access.c b/tools/testing/selftests/bpf/progs/verifier_kfunc_packet_access.c
index 88009566d92f..f0b4d28c2d13 100644
--- a/tools/testing/selftests/bpf/progs/verifier_kfunc_packet_access.c
+++ b/tools/testing/selftests/bpf/progs/verifier_kfunc_packet_access.c
@@ -3,12 +3,17 @@
 #include <vmlinux.h>
 #include <bpf/bpf_helpers.h>
 #include "bpf_misc.h"
+#include "bpf_kfuncs.h"
+#include "bpf_experimental.h"
+#include "crypto_common.h"
 
 struct nf_conn *bpf_skb_ct_lookup(struct __sk_buff *skb_ctx,
 				  struct bpf_sock_tuple *bpf_tuple,
 				  u32 tuple__sz, struct bpf_ct_opts *opts,
 				  u32 opts__sz) __ksym;
 void bpf_ct_release(struct nf_conn *nfct) __ksym;
+struct cgroup *bpf_cgroup_from_id(u64 cgid) __ksym __weak;
+void bpf_cgroup_release(struct cgroup *cgrp) __ksym __weak;
 
 char _license[] SEC("license") = "GPL";
 
@@ -45,3 +50,153 @@ int kfunc_packet_write(struct __sk_buff *skb)
 		bpf_ct_release(nfct);
 	return 0;
 }
+
+char crypto_buf[16];
+char crypto_iv[16];
+
+SEC("tc")
+__description("bpf_crypto_encrypt() to an skb requests writable skb")
+__success
+/* bpf_unclone_prologue() */
+__xlated("r6 = *(u8 *)(r1 +{{[0-9]+}})")
+__xlated("...")
+__xlated("w6 &= {{(1|128)}}")
+__xlated("...")
+__xlated("if r6 == 0x0 goto")
+__xlated("r6 = r1")
+__xlated("r2 ^= r2")
+__xlated("call")
+__xlated("if r0 == 0x0 goto")
+__xlated("w0 = 2")
+__xlated("...")
+__xlated("exit")
+__xlated("r1 = r6")
+int crypto_encrypt_to_skb(struct __sk_buff *skb)
+{
+	struct __crypto_ctx_value *v = crypto_ctx_value_lookup();
+	void *data_end = (void *)(long)skb->data_end;
+	__u8 *data = (void *)(long)skb->data;
+	struct bpf_dynptr src, dst;
+	struct bpf_crypto_ctx *ctx;
+
+	if (!v)
+		return 0;
+	ctx = v->ctx;
+	if (!ctx)
+		return 0;
+	if ((void *)(data + 1) > data_end)
+		return 0;
+
+	bpf_dynptr_from_mem(crypto_buf, sizeof(crypto_buf), 0, &src);
+	bpf_dynptr_from_skb(skb, 0, &dst);
+	bpf_crypto_encrypt(ctx, &src, &dst, NULL);
+	/* The kfunc does not move the head: the packet pointer is still valid. */
+	return *data;
+}
+
+SEC("tc")
+__description("bpf_crypto_decrypt() to an skb requests writable skb")
+__success
+/* bpf_unclone_prologue() */
+__xlated("r6 = *(u8 *)(r1 +{{[0-9]+}})")
+__xlated("...")
+__xlated("w6 &= {{(1|128)}}")
+__xlated("...")
+__xlated("if r6 == 0x0 goto")
+__xlated("r6 = r1")
+__xlated("r2 ^= r2")
+__xlated("call")
+__xlated("if r0 == 0x0 goto")
+__xlated("w0 = 2")
+__xlated("...")
+__xlated("exit")
+__xlated("r1 = r6")
+int crypto_decrypt_to_skb(struct __sk_buff *skb)
+{
+	struct __crypto_ctx_value *v = crypto_ctx_value_lookup();
+	struct bpf_dynptr src, dst, iv;
+	struct bpf_crypto_ctx *ctx;
+
+	if (!v)
+		return 0;
+	ctx = v->ctx;
+	if (!ctx)
+		return 0;
+
+	bpf_dynptr_from_mem(crypto_buf, sizeof(crypto_buf), 0, &src);
+	bpf_dynptr_from_skb(skb, 0, &dst);
+	/* The IV comes after the destination and is not in the skb. */
+	bpf_dynptr_from_mem(crypto_iv, sizeof(crypto_iv), 0, &iv);
+	bpf_crypto_decrypt(ctx, &src, &dst, &iv);
+	return 0;
+}
+
+char crypto_dst[16];
+
+SEC("tc")
+__description("bpf_crypto_encrypt() with the IV in an skb requests writable skb")
+__success
+/* bpf_unclone_prologue() */
+__xlated("r6 = *(u8 *)(r1 +{{[0-9]+}})")
+__xlated("...")
+__xlated("w6 &= {{(1|128)}}")
+__xlated("...")
+__xlated("if r6 == 0x0 goto")
+__xlated("r6 = r1")
+__xlated("r2 ^= r2")
+__xlated("call")
+__xlated("if r0 == 0x0 goto")
+__xlated("w0 = 2")
+__xlated("...")
+__xlated("exit")
+__xlated("r1 = r6")
+int crypto_iv_in_skb(struct __sk_buff *skb)
+{
+	struct __crypto_ctx_value *v = crypto_ctx_value_lookup();
+	struct bpf_dynptr src, dst, iv;
+	struct bpf_crypto_ctx *ctx;
+
+	if (!v)
+		return 0;
+	ctx = v->ctx;
+	if (!ctx)
+		return 0;
+
+	bpf_dynptr_from_mem(crypto_buf, sizeof(crypto_buf), 0, &src);
+	bpf_dynptr_from_mem(crypto_dst, sizeof(crypto_dst), 0, &dst);
+	bpf_dynptr_from_skb(skb, 0, &iv);
+	bpf_crypto_encrypt(ctx, &src, &dst, &iv);
+	return 0;
+}
+
+SEC("tc")
+__description("bpf_cgroup_read_xattr() to an skb requests writable skb")
+__success
+/* bpf_unclone_prologue() */
+__xlated("r6 = *(u8 *)(r1 +{{[0-9]+}})")
+__xlated("...")
+__xlated("w6 &= {{(1|128)}}")
+__xlated("...")
+__xlated("if r6 == 0x0 goto")
+__xlated("r6 = r1")
+__xlated("r2 ^= r2")
+__xlated("call")
+__xlated("if r0 == 0x0 goto")
+__xlated("w0 = 2")
+__xlated("...")
+__xlated("exit")
+__xlated("r1 = r6")
+int cgroup_read_xattr_to_skb(struct __sk_buff *skb)
+{
+	struct bpf_dynptr value;
+	struct cgroup *cgrp;
+
+	cgrp = bpf_cgroup_from_id(1);
+	if (!cgrp)
+		return 0;
+
+	bpf_dynptr_from_skb(skb, 0, &value);
+	bpf_cgroup_read_xattr(cgrp, "user.bpf_test", &value);
+	bpf_cgroup_release(cgrp);
+	return 0;
+}

-- 
2.53.0

