Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798666471;
	b=aKL8LfP6F2WELXCUrpYA1dQBV2ea2c3UIoTEqYhyM0CqtA24eGPN7o0Hr+U0HiNAFlLT
	 w5+wIW2MrzLeUChPj8709Tbt0CqNRXu0lBv9hiOAmMaYsQGMEfe/wZYgj2Y3f0cR0QYwX
	 ZXNg+uYwXkHK6aWg6ywbdeknHglfmt7y6w6qqLjWAaiFfsMg+745JAe5YeWwixV3Yj4Vd
	 X0NYGaUl4/F2srZLjN4Zwcv1a7fmJKifVTA3+FmTMYB4ru2vp39vTd7OqH+O4BEndiuyx
	 IekrtKSQ+Dtbpsl2u1GUTj3F+btKoXdA/LbKHAutLk+y7I1rZBOjoXrAtC0fA+OsIWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798666471;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=0onbn5uwUMr7SVdjq6P2ZlveYchP2Xos3ngARUMPXbY=;
	b=ipXs0L1tiQyqf77+EGFL9EvYfNYsbdq5hVC1PU4Rf2Msl56r55NVfUu89u3uJ1y/JsBf
	 dJdZewQzY3p9IcPJ1CxXbeG06vghmYqv81kLVPgklZFgyr+U1w40WxQeloEL1Hjvvnqjq
	 L80/xRG+Hha3MoLGJTAE0LfUdFMPsB4F44njTBGhuoi5B8g6HOJ7Zo/efXIeTP0UVMOWJ
	 rxY7GCQr532CUkFjMWIkNK6NkFpDkzPJ38syXqEMri9zSD7F9Jf/oAHAsBuzDPi6zeFR5
	 flKwFrINPIjlhgKJ+N7pKgVJ+qGzWNOdCJ3TMVqY8aCrcxgbawCFvGbRyWEFhKd/8SQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PGPD3Tu9;
	arc=none smtp.remote-ip=209.85.222.169
Received: from mail-qk1-f169.google.com (mail-qk1-f169.google.com [209.85.222.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7CA6606A684
	for <linux-kselftest@vger.kernel.org>; Wed, 30 Dec 2026 21:34:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7CA6606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PGPD3Tu9
Received: by mail-qk1-f169.google.com with SMTP id af79cd13be357-954596b8e8cso807915885a.0
        for <linux-kselftest@vger.kernel.org>; Wed, 30 Dec 2026 13:34:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798666470; x=1799271270; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=0onbn5uwUMr7SVdjq6P2ZlveYchP2Xos3ngARUMPXbY=;
        b=PGPD3Tu9dIlviPEKFbmuRjUH9X/mHeR64Ax8bOkC1dkQIyrP08sQGsrhIAmLP0gxOe
         34MVoK+TX/imceKofRDHDcoFt5cHzr7ZI6HyTcfcP0IHz88U/OBhq8io+3C1wv1KUQwG
         FhefheNg984JMlt2ir+6JPPPk4lLViMvY4yR8MUbrCviENnw6dejPlunSdKPYyPvvscx
         8hZNL/2xofoN/o2rGeV3RlJNpZrNG56enGVfPMDMfZYJVVp2GWP/YyMcacarQNAy64Jj
         66cTuifaLGEgTdS9th8J/OQEcugae4b8xd9AK5vTK728kNSeinEjdfVFBEHNtbW6cNDT
         UZwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798666470; x=1799271270;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=0onbn5uwUMr7SVdjq6P2ZlveYchP2Xos3ngARUMPXbY=;
        b=XJWmNxOq4AAglG+LrVss/vwnZ5vIpKk8eSKDaQkNBSC9TFTX5pOtBgEXl0ptKE1cql
         LwF31ryHlbiKSimAbnW72bQiemVFA0/9rd0rcmOopRvWz9Oxl8HzxwuLiWei9KE6U5zb
         nPmTLmUzI/4aO/a6J1n6I3Ux2WDXJW2NlrRI+pi0t3TrpWck3EaVYRtbxdGd+XPd5YkN
         UeONRwJTzLK8L/TmIG2P/ZwFkCWBHVRMi/LVKp+1qEh5R3wFJ56IFduDB5bxlNOenvuP
         ZjV6gQVgctxw9lj4iqMVXDGz2syFHaktDt6RzMHvOxTyNxVS+m+DOZip+GwVEkTOP1Od
         NMXg==
X-Forwarded-Encrypted: i=1; AL+hErEY5TrfGVM0QrjsUNZXh+gCUV6meuTl7H6rzgWksAOi3sNDRN5PFiLz9J4KIrxs1oq3y5hqtUfOqmfTzlYZNJM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEMRTfYSzMvZYGiN4B9J2ld1L2YI3zQvudsppv/CnSiHbVXszUV
	8Npzcg/id//Jv/nQBisqU69TwjO0SmVMawstykfEa2Gr2nMu6+qLpxVa
X-Gm-Gg: AZFdTZcqFmeuYgvgsppl82JYsMMSMJTIV1qc4kNMCtSO80T5pUz1j/fPtXxS0aC9Sib
	UZtMzs/RlXj+2GBncfQscsAF9cos7m7lJ1TO3AKGLNok6iuyRMUZNDd10wH7pL6pqMrxFcg/Y3i
	BVylfB7S8oZ6wmxARAVYMn57KZQ3v9hPi2WMsAC+Cm12oByFpw5fo4RCuQEwTTdUndStBM6xaAq
	VU6gCamQzavbbex3LIr5TbSYj6U+F7dQaasumOMoVDk0bys+EuoN9itzqhxwOMDllZyp2tvsAKL
	RzCuJuIlLcbJ0uWHfg6FaUj3+7dx53RjCako9L5xve/E1+rc2SXdTOXpZ7TQPfOzYNnrozszg5E
	yNHtIuNdmz+cTMJPzF30tRYSD6LCxt5byd3jQf6hBtbt7uR0ENkFV1sIvjeQn5hlskYEN7+Z8QH
	VZd8VsVfPBlRiDZaoMAHyA4j68eRULCx6VrkJMtnfg/onM1ct4/PgnvGTNXN4/U+9tkRAZh+tyl
	zgtUxuSqfipk+7QiWG9s+L1egRjOxZ7bgH2EpKwx9UpJVp9IYdSaGiodd9PVWxcuKAsASZkCkEx
	MoQUZ8zGy/taF5fB2ukI+w65+F6g3SfFyOjTUvFIUWipcBWYr24y3w==
X-Received: by 2002:a05:620a:1997:b0:96d:67a8:fa9 with SMTP id af79cd13be357-96d67b770d1mr131272785a.65.1798666469696;
        Wed, 30 Dec 2026 13:34:29 -0800 (PST)
Received: from [127.0.1.1] ([187.15.141.74])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-952f9580240sm2581754985a.40.2026.12.30.13.34.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 13:34:29 -0800 (PST)
From: Nicholas Dudar <main.kalliope@gmail.com>
Subject: [PATCH bpf 0/3] bpf: Unclone the skb for kfuncs that write to it
 through __bpf_dynptr_data_rw()
Date: Wed, 30 Dec 2026 16:34:14 -0500
Message-Id: <20261230-bpf_crypto_kfunc_skb_unclone_20261229-v1-0-cf9b6eb8bce1@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWNUQ7CIBBEr9Lst8SWBk29imkI4GKxCoSlRtP07
 oL9mrzJy8wKhMkhwaVZIeHbkQu+QHdowEzK35G5W2HgLT91vG+Zjlaa9I05yNku3kiatSz5DB7
 lbvGBiX44C2UROy6gbMWE1n3+P1coEzDuJS36gSbXh6ppRch0Ut5MtSri8aUoY4Jt+wGT14awq
 wAAAA==
X-Change-ID: 20261230-bpf_crypto_kfunc_skb_unclone_20261229-53975afee125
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

bb72c2866831 ("bpf: Unclone the skb for kfuncs that write through a dynptr")
made the kfuncs in dynptr_write_kfuncs take bpf_unclone_prologue(). Three
more kfuncs write to the head of an skb in place and are not in that set,
because the dynptr they write to is not their first argument.

1. bpf_crypto_encrypt() and bpf_crypto_decrypt() write the output to their
   third argument and, for CBC, the next IV to their fourth. A tc program
   that only writes through them changes the data of all the clones of the
   skb. The patch adds a set for kfuncs that write in place,
   dynptr_data_rw_kfuncs, and treats a call that passes the dynptr of an
   skb as the destination or the IV like a direct write.
2. bpf_cgroup_read_xattr() writes the value to its third argument and is
   registered for all program types. The patch adds it to
   dynptr_data_rw_kfuncs.
3. Selftests: the translated program has the prologue in all four cases.

Tested on x86_64 under QEMU with the selftests config, at each patch:
verifier_kfunc_packet_access, crypto_basic, crypto_sanity, dynptr,
kfunc_dynptr_param, cgroup_xattr, xdp_context_test_run and summarization.
The new tests fail without the fixes and pass with them, the rest pass
throughout.
A full test_progs run at each patch shows no other change.
Also with a tc ingress program for each kfunc and a packet socket on the
same interface: without the fix the packet socket reads what the kfunc
wrote, with it the bytes that were sent.

Claude Mythos 5.2 assisted with this patch series.

---
Nicholas Dudar (3):
      bpf: Unclone the skb for the crypto kfuncs
      bpf: Unclone the skb for bpf_cgroup_read_xattr()
      selftests/bpf: Test that kfuncs writing to an skb dynptr unclone the skb

 kernel/bpf/verifier.c                              |  32 +++++
 .../bpf/progs/verifier_kfunc_packet_access.c       | 155 +++++++++++++++++++++
 2 files changed, 187 insertions(+)
---
base-commit: 204d9a62039b78714199e4e77b03d07618af1f3e
change-id: 20261230-bpf_crypto_kfunc_skb_unclone_20261229-53975afee125

Best regards,
--  
Nicholas Dudar <main.kalliope@gmail.com>

