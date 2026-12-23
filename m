Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798026147;
	b=JV+1sqgtuR2a2oaLgdn+8UjjUyeTT7H5Nx88OEwsM4qB6powgSsqWnD8l33MR+tRd3Mv
	 cbaRcmqsQiqecSYf8H+ViuM5yJkZ+8MmzZrzDBPl1xrFR2PH2O876y2+VXSCLQORVOyTv
	 by8FjQ1Y7XePf5PT1JJHi9jZG4pgZzQXAfmbciVM+/Uq78nCeumenmGNwBDm/OVAKwA/U
	 qVHZX+ZpM4NRUlO+IB0w4vdM87L+7YL83ppIZe5FAnNuDG5FyzZP+kTXZUUuWQWTqvDHg
	 gREcmWuD8Xw9MdzZOpcGzhkblXedRCUO6M49cBAniPUDnH1jx7rwQAB161lZXjf5OMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798026147;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=BH/s9kZuzLNSBGOLT8cY/qPupLn5STrTUKsbPAiFmCA=;
	b=prcZNdPrwp9T0G1rJrcOqAczafTH7o4kLED8oOw/RnIqmWe8W7jrI+E7o3X3tdoTJWMJ
	 n0yA+PzgN35qGGzUt8Ojwjp8OzL5JdvTosHLm97zSZ8z0pGN1uTLqIDcFqKCGkDrP8B1q
	 TQqjzCrkdgjuuBOVjlQF6C/cROIgcOKKmZKg5NdNXbjo951etPJ4EnMjrk8EXhToxUOQ6
	 pi2Jt64s8fblUdzDf9bD0dJrQFRZO5kz+B8nJ6KR1G+o4mx96nRM5aCCfJuX9byzgafH+
	 RMSUEArcRNdcgDRj8ywYwe0zQCd0+uTNWEIeP5TAejHydNTxoYkI13l10NeOVinOKLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qlZswdCJ;
	arc=none smtp.remote-ip=209.85.210.182
Received: from mail-pf1-f182.google.com (mail-pf1-f182.google.com [209.85.210.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C66AC606A31F
	for <linux-kselftest@vger.kernel.org>; Wed, 23 Dec 2026 11:42:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C66AC606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qlZswdCJ
Received: by mail-pf1-f182.google.com with SMTP id d2e1a72fcca58-8e1602a5d15so840824b3a.2
        for <linux-kselftest@vger.kernel.org>; Wed, 23 Dec 2026 03:42:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798026146; x=1798630946; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=BH/s9kZuzLNSBGOLT8cY/qPupLn5STrTUKsbPAiFmCA=;
        b=qlZswdCJEkQAPYnelqAMVAitahm99aN4EkBmTLWv1e+uPbGLygYdTMe8WCnC2u0mDI
         J2046VrMaxRW4r2MvFcycJpiUtqo5USFXg14UiqUpdO8HuKoUUT8PifpAAbPFw8YxHlr
         JnxW3yj7Li1JsIHcFlcucCLWluvDuPdHqJKO8OTPj3co5ooLAsnwBnrRYNVo4wRVWlNA
         TkcJiIeqc9/oYGVZrVMJwx5fVrFVRyaOwjsi51xf71XZm05wWuvfuXyuyZ808P/QaFcM
         GkoFzk4eRewKAA/3S+xT+noIIA5tIXkL4qDIzTE07mc+aWbQcZV2owyx8bsqxSqJc6WT
         oBGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798026146; x=1798630946;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BH/s9kZuzLNSBGOLT8cY/qPupLn5STrTUKsbPAiFmCA=;
        b=A6sNlQQSSFp97UXuCj787rgAUvSgp04oKFYOa/BiUMECeoLkgRZK+KcfYDPv8q0ukO
         tgHEc4jqKo/TQR74qI0anhy85sOjs8cx1WKui+yHhMbJ7CtsulI/LoovrWjIdJdJttLS
         NDIirkARlmLm4GIvklFW69Aeb00zYVCXhdyc3vK0kMo+EYwJ+qudFYWdMTtLI7rZ+fLI
         mIk5Bj1gQg0S15RZ59KB4+toZ+0bT7aX+P8mTKmQi4TygikcJWG+l0J3cFLYMnvt+rU7
         jvfrjooK8Bo1lQgwkR2hefaSGWB7e6zLN4YuFVZJbPsAqs5E3Jq8FYuun1MUWHfvYASO
         282A==
X-Forwarded-Encrypted: i=1; AL+hErHQGWjCXh3SRGoidKFZrz1fJ4dGjdbrw1TyF7W4xR3bGLWiPHLBcFbixopEirru2TxU09k3xW40b3qwYvjqupY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFnzuSqj56I40tiDRA2QfdwY8E9BArcnlPUZQwkovBHcsZFZ2sT
	IFDYYXvpZyFAJGXS9hoDwQEX04jM1Tj6/xLSJMjRmf6n8IKVTIq9vGQ5
X-Gm-Gg: AZFdTZcyWl7d8Pn4yN/IAocaj+MlCLqx2C28njJ70DNzs+NzHMiGjuRSy84PotKfAKI
	g59xkpgZ7Utkso65MX+wDs4B7Fdd1Wje0zWyW6DtThtF6YoGTmhhUPdwNXAZjXm1RJYwXR/WT9I
	NrT0vhut7NCnStMvFmZ75vta5ckrOhTAjy1uUuIMoDCajG4pICyGe8eSEVEc42eEu/1AaNvHlRN
	ogD3KO1aoW8z6RZC1NmnnnEudKg6b6cftxXR4DfGX4PqhGAwvH8Ukf1LtALESHqM+D0xhqfn2Uq
	mn5y0S1/rmkw9UuNkBjXJniGX5hjyWXxoRxHJ8V/xo22Zx9bxy2bNKn9lK50ZAJJ5RmfbveRiYC
	Gq2Ybkw3JPHxaszAeazH64UhM7/WWgTAWASHd0OKNia/Lc6Gptv6kE4Uf/c2j93JiVb3XA8kp2b
	XTDLUpDbaV9ng55e12tRCiM58prkyn1qKwoQMk+Tw2oSqbRzQgMw1bbsP+mrfXdT7XqVGl5Cfmp
	Ck1AGqA2QwdkI4rvwwurUGnAjL5h+I7H5bZknbC8zbu6xejmXR4XwrerhO7pXM40dkvJtAJWSZI
	Q47dCKM7z1mQpHPFiJaiLir/Zd8iMSBAkAhSyYuGL8vxznU9PJVA5r8=
X-Received: by 2002:a17:90b:48c1:b0:3b9:60b7:c27d with SMTP id 98e67ed59e1d1-3bbbb46ef5cmr3783862a91.31.1798026146012;
        Wed, 23 Dec 2026 03:42:26 -0800 (PST)
Received: from dreamer-R7000P ([52.141.46.75])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3ba0f1dd4a6sm20172254a91.10.2026.12.23.03.42.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 03:42:25 -0800 (PST)
From: Haowen Deng <denghaowen59@gmail.com>
To: bpf@vger.kernel.org
Cc: ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com,
	martin.lau@linux.dev,
	song@kernel.org,
	yonghong.song@linux.dev,
	jolsa@kernel.org,
	emil@etsalapatis.com,
	ihor.solodrai@linux.dev,
	shuah@kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH bpf-next 0/2] libbpf: Allow clearing program log buffers after object load
Date: Wed, 23 Dec 2026 19:42:08 +0800
Message-ID: <20261223114210.675-1-denghaowen59@gmail.com>
X-Mailer: git-send-email 2.56.0.windows.4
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

Applications can free a per-program verifier log buffer after loading
the object, but bpf_program__log_buf() still reports the original
pointer and size. Allow callers to clear that reference with
bpf_program__set_log_buf(prog, NULL, 0) before freeing the buffer.

The first patch updates libbpf and its API documentation. The second
checks that clearing the buffer resets both the pointer and the size
and that setting a new buffer still fails for an automatically loaded
program.

Tested in an x86-64 QEMU guest with Clang/LLVM 20 and pahole 1.32:

  ./test_progs -t log_buf,manual_load

With only the test patch, log_buf/clear_prog_log_buf failed with
-EBUSY and the getter returned the old pointer and size. With both
patches, all 10 subtests passed with no skips.

Codex assisted with implementation and regression testing.

Link: https://github.com/libbpf/libbpf/issues/750

Haowen Deng (2):
  libbpf: Allow clearing a program's log buffer after object load
  selftests/bpf: Test clearing a program log buffer after object load

 tools/lib/bpf/libbpf.c                        |  2 +-
 tools/lib/bpf/libbpf.h                        |  8 +++--
 .../selftests/bpf/prog_tests/log_buf.c        | 33 +++++++++++++++++++
 3 files changed, 39 insertions(+), 4 deletions(-)


base-commit: 204d9a62039b78714199e4e77b03d07618af1f3e
