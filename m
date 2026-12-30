Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798666474;
	b=bAyxXSLBPy3Y9xE/CTR011gfP82roUM05F7dBE4ARJBxgw/UNtB6bICeyVUp982FZt+0
	 5JcLN4frGApLffXZ4F5xYoyMrd2Q/D1BRTSsog/jeS+shY7VydCs+efxtSm0Y1zHrYrQb
	 67dunS2HWegiJ7Cd1AXuuMKIprlEzVRNUbd5HKlJ8aCnqpE5JlDe5+YnBsnD8e63ADx3h
	 Z3NWORtT8pPvEan6GfJBS3LHFICrM6AvjHXQh0AMbbeIGWwK1EFBUnRIcO/dTZQB/A/sl
	 XWrJI1F4fPdbJJJKbmTunW+rD7rWM2D068CyklRTL1g8Er9HrPcgkh3R7MQRca5ChEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798666474;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=bRlj7znMN8CpGGOgLH6ClzLd5lopmOvyqib8To0kh4A=;
	b=XPqdkjVarlnOAzOG0y7nJpf9InB5zPZqSxa4ZJ/X0dsNoRKcOiF2nOO8R0j0pNlravFK
	 SzzU656LIkJ0GSg+4EO9URJ02dN5QAHHlPhKoBLwRlRCE0bvzkFgukT/vT3jfQ7DbijPN
	 AkNrLiMP3sVX4ebQqFfcbECU78nsk/JNmQt0qnddzByLnrbhDHAV3dHDgbp1kbUAFFrPe
	 ciU+6WPG11xW5eezYyYmttC5ia07wfObOLRuLW4f5tFnohxlQiWcyPiEy81yv7QHrPi31
	 9qDVcd0ZcTWamg8zlnhMarF5T0f1NXmAchN/Y6qz7oyk/0xuNmdjPjAtcuBFK4WzbIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kvPD7wtm;
	arc=none smtp.remote-ip=209.85.222.173
Received: from mail-qk1-f173.google.com (mail-qk1-f173.google.com [209.85.222.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C2DC606A31F
	for <linux-kselftest@vger.kernel.org>; Wed, 30 Dec 2026 21:34:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C2DC606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kvPD7wtm
Received: by mail-qk1-f173.google.com with SMTP id af79cd13be357-93a40a9a01aso1004338785a.0
        for <linux-kselftest@vger.kernel.org>; Wed, 30 Dec 2026 13:34:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798666473; x=1799271273; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bRlj7znMN8CpGGOgLH6ClzLd5lopmOvyqib8To0kh4A=;
        b=kvPD7wtmi4e73eaQHCwpIBuLeTRPZMqipKSwladx8x7us5PslaQNiB2aVCR6ZE1Yd2
         7R3sqY4gvEfKLWduPc5b/O8WU30CzDnx2KHmb7lLOx571MjVpyK8FStV8xg90MrNnFnJ
         /GAdny0LzOb55q4BK253WJjVjJg9nLCteGVdB3NI2ezUib/xe8iVjGopzoWfUaCasxm5
         Ie4aOmRXOnlxhLcLWp3G29/UwWjtt8fS6KpWmdpYbRxkN4a2m9flbu+wCMNXPNKLdK6I
         iilS+Ua7yqcCMCIqRmqU8hMw/yKhtW4j5YMOUR1+3C/yGzfUoJHijj6/itSTWK429ERz
         lmSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798666473; x=1799271273;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bRlj7znMN8CpGGOgLH6ClzLd5lopmOvyqib8To0kh4A=;
        b=jrCoxOPlMzUPIEmeGkf5Z3q7xFpsj78JBWtmzhu8oF9ZMFpW5iGNQHaQCflFhiNluE
         h0zxyCpvgwquSfyBd6G4xi81pJ34alDlOTJA1STdwMvhqsbKvlxhWj9DgHb/Yia2S3W6
         aIYZ2rsJjGQ0PEtpDjI+7CdcZQ2l2TTiF0ZxMPyIo42TiqJaS6xdjFULdgqB953zGZ7l
         g61FC8ngVZeGksG1wBZQtv7zL94gKb+rQ+Gzmz05VnIQ5tetwogqydqw2DAujBSE9/kR
         iQGJyUd0RqjkYzlTuldbYcqD0vLmtCsJuhtlR29Er94/MdwNhGXiI5UVY9ZCOMGvGDV7
         ZETw==
X-Forwarded-Encrypted: i=1; AL+hErFoNCkqJoDmbVvtrE00f26/p7rEavVDD6nZsa0BpMq8n4UGzCZ4YE3fqmILoJyfNXYMbCopzUQjIWVNhBxjMWE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFUsXGA/2QP8l8MbLfZCB0/ERm/Oy+AywtRbYB3jdeEnoOcjXFX
	mmvVXve/C8v0DS3b+eDgNjMLFuhn2S2dCSWMNdWokj9Z2qoDOAE1zLvn
X-Gm-Gg: AZFdTZf259MCS2isbWOVbQIibdBejkH+EhzAAWL8RfweHGnQMlI4p4mqQWYkR4bqnlb
	Gexwe5OjsSOZ8mY41rcis1irrioc75a+2sm/piRhz+hofh4v4p4oSpogFv5PLm7g18ZzzBxEVG6
	HDGVDW74FUDMGhYKsYxgIwptfv3FKxQZubzsB5ui6QT3ngdM6ozW6JiMtkDCKiD5gZmC9r6lmcg
	Wa/c+aypt78zZkarp8v7cFDgi8sGB/Xq6W3ZONx7/sjbalDTPojb4wCsrmLp6q1urDjdsgWxmrn
	FGCh3wp9X+1UipesV7Bu80iUKd2ljYnTqbdHUQbMUOr3/zi8l1ExfehKyGFDZLLF3T5BDyTZvgB
	KyoIgq1+gdZYQq7S1kuXOnBBcKmv5qWSngPYovK5QZo6uOgl7in3DnAYXBO+dwYYDdCbOIQeC1z
	4fDx+eBmmrwEZ7RTwvEPF7iVvWkqQSCY7MWeVR/z6TguIf1xfTy+NtkcynhT7wa7kPvpok5zKNr
	eO9AXXBufg+upDb3Cfl9NnOoND6Qk/2vB28zmnlIE5eajFlMEbvjijg0vYIoybsr8224yxKAhpT
	/+KTX4HMEJOJoTm2pLRGYzhTfjaIl2ad/S1wydqKV42Xkxw713mFYw==
X-Received: by 2002:a05:620a:4710:b0:954:a700:4642 with SMTP id af79cd13be357-955a2924381mr5092155885a.30.1798666473452;
        Wed, 30 Dec 2026 13:34:33 -0800 (PST)
Received: from [127.0.1.1] ([187.15.141.74])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-952f9580240sm2581754985a.40.2026.12.30.13.34.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 13:34:33 -0800 (PST)
From: Nicholas Dudar <main.kalliope@gmail.com>
Date: Wed, 30 Dec 2026 16:34:16 -0500
Subject: [PATCH bpf 2/3] bpf: Unclone the skb for bpf_cgroup_read_xattr()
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
Message-Id: <20261230-bpf_crypto_kfunc_skb_unclone_20261229-v1-2-cf9b6eb8bce1@gmail.com>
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

bpf_cgroup_read_xattr() writes the value of the xattr to its dynptr
through a pointer from __bpf_dynptr_data_rw(). The kfunc is registered
for all program types, so a tc program can pass it the dynptr of an skb.
If that call is the only packet write of the program, the verifier adds
no bpf_unclone_prologue() and the value lands in the data that all the
clones of the skb share.

Treat it like the crypto kfuncs.

The issue was identified during an AI-assisted code review.

Tested in QEMU with a tc ingress program whose only packet write is
bpf_cgroup_read_xattr() and a packet socket on the same interface. Without
this patch the packet socket reads the value of the xattr; with it, the
bytes that were sent.

Fixes: 535b070f4a80 ("bpf: Introduce bpf_cgroup_read_xattr to read xattr of cgroup's node")
Signed-off-by: Nicholas Dudar <main.kalliope@gmail.com>
---
 kernel/bpf/verifier.c | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/kernel/bpf/verifier.c b/kernel/bpf/verifier.c
index a0079f8cda6f..2d766bf40eb0 100644
--- a/kernel/bpf/verifier.c
+++ b/kernel/bpf/verifier.c
@@ -15142,15 +15142,20 @@ static bool is_kfunc_dynptr_write(struct bpf_call_arg_meta *meta)
 }
 
 /*
- * These get a pointer from __bpf_dynptr_data_rw() and write to it: the output
- * goes to what their third argument, a dynptr, points to, and the next IV to
- * what their fourth points to. The head of an skb stays where it is.
+ * These get a pointer from __bpf_dynptr_data_rw() and write to it. The crypto
+ * kfuncs write the output to what their third argument, a dynptr, points to,
+ * and the next IV to what their fourth points to. bpf_cgroup_read_xattr()
+ * writes the value to its third argument, which is its last. The head of an
+ * skb stays where it is.
  */
 BTF_SET_START(dynptr_data_rw_kfuncs)
 #ifdef CONFIG_BPF_CRYPTO
 BTF_ID(func, bpf_crypto_decrypt)
 BTF_ID(func, bpf_crypto_encrypt)
 #endif
+#if defined(CONFIG_BPF_LSM) && defined(CONFIG_CGROUPS)
+BTF_ID(func, bpf_cgroup_read_xattr)
+#endif
 BTF_SET_END(dynptr_data_rw_kfuncs)
 
 static bool is_kfunc_dynptr_data_rw_arg(struct bpf_call_arg_meta *meta, u32 arg)

-- 
2.53.0

