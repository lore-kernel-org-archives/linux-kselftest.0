Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797177165;
	b=uXyQU2QIwmLBDcdh1mPrwHEXaEnSMdPAsOnbfxMYlMW8jUdTOIMKFrKrm3spJT03ASCJ
	 Ccx6U3+m1YiH5ez8cMotgtKR7RRyrpWtd55+HD4J1ae078eQS3SqGUrUMgggoyAG94sS2
	 7zAwthqIfhiTrU3Q9SfYlnLjIq80fnlnqWj4brn/+8Jv69wqbjMLTAg7YlUBSURCSX8Tq
	 R25tV0lIcnP+qWv4nDG7d+FEwPbD+rp/JJUoihHYSf+9QOT1tMhYJTQ61+U9C8Acd/rPV
	 FUFNuCDS9NLeFeVcE040j1GvsUSlZKJnz/pTO7PH6Dr5jXK37EjdKgj+yP0QuRHSQyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797177165;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=RA9uoBAYOosTvczXVMrWqv8LudzQUx80DzjAcp5sFHs=;
	b=pJx3kk0km0Gq+BIBFQMVePECQS6l7sRgqcQBoeH91voJQ4MIyDKTPNtGcssxuSgD4elH
	 UYnWxxxlyOdpsJWQy1j+cODpVqXP+KpD35RT0G5o+fm5Ru1fp/G7fIqMGTky3fAYyx9St
	 Z6jANyO6NdpdRCsAAkjU4HoPC7NAaf1+DPOuLOvYPrSOdtKHNOlrocamIgkCEjEQbjqWz
	 4WKN+YCpf43AiaQFdWsD61d6H/C4uBlZi4FO5jfhR8cOnq8vY79Ld8ZoqQz0qVqKApU7y
	 0MAv17k3UhcyL420BPNrRl+6R5drEyI9q3agKgZVdvX2htn7u+wYvzh2m0CDT3ePdZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S6ZRJuVb;
	arc=none smtp.remote-ip=209.85.219.52
Received: from mail-qv1-f52.google.com (mail-qv1-f52.google.com [209.85.219.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 286F3606A327
	for <linux-kselftest@vger.kernel.org>; Sun, 13 Dec 2026 15:52:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 286F3606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S6ZRJuVb
Received: by mail-qv1-f52.google.com with SMTP id 6a1803df08f44-921365696d9so18385246d6.1
        for <linux-kselftest@vger.kernel.org>; Sun, 13 Dec 2026 07:52:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797177164; x=1797781964; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RA9uoBAYOosTvczXVMrWqv8LudzQUx80DzjAcp5sFHs=;
        b=S6ZRJuVbr3RA6A/YDhqgfq7K8iYCqO0CEXL+j3JDFrADLbt7PQHXLdQu+naC8Ks6bp
         caJFgBnIIY40VPpkmXnHXzFZn2/+Licbi+3OvvgiiLmY8ALXluk4HR/KDW93c+Ro1SrR
         v2WgGcKC0jOXeCfhNl2Ud+5Rit8kSjZsM1/ZHstE1pRBaFNsk26vNT0BEM+XHxbnfZi3
         56UHuthgTAhhzg8jkK3vLxZjTYD+teDXz8WS53GIxFml9aIJxng6fTSdiefGOQGWOrrr
         WviP40++IW8hEE+AQNIGogxYIVfBtRF97cXYtBuiHg7F65Lajsksn6mnySz9FZmpqlBt
         wLyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797177164; x=1797781964;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=RA9uoBAYOosTvczXVMrWqv8LudzQUx80DzjAcp5sFHs=;
        b=QA+stPGD53Bzd/K97t52xp7G+wvZsHCQV42P2XNyj6kKJ2Nzr29k8418mVrB/iL6qv
         c/1B6m/HWBTCJVZOEf8Ql+nrpbQDQ5Yb++wxcOXgoRmyiBS9cP1/llskFNbI5SYK0ZNZ
         p85T/xkaKKoY2eCbniRZ+yhWFI91jE4oAARpgYVhiri8tdC0+44C7ayyYhT4lQMzMM2p
         2bFm3q2gHRguA7hSY195cQqM7aGLljcpnzefn8oay2WxdwDpkuX0ExXkfbcaue1G5fvP
         3P7sSH2aGDySI/q1ZDNwrnBeGPTNLoxZ6HlkCY8xb6CNpKMFVNRy7bbAnCwKdKEEm1sX
         ld1g==
X-Forwarded-Encrypted: i=1; AL+hErGnWb7rXnfCjtTY8kxIGnOHIIgSa8R39IwfzVgss0YzQz18/Bhv8TJr+p/E64TBdWdwyBnOlt0hMD66engVS9k=@vger.kernel.org
X-Gm-Message-State: AB4q+uGvmJLuOVcwCMybY+i0om4RFKJUtO+2DOsJh5hVKp8QMRpvKFSo
	iAi6mWnVoeH8aPoMeTYwPgBn9rW8gcWWK2PTC4V/00yckyEQZKf74BMf
X-Gm-Gg: AZFdTZdXq1KrITnG/2ZXWOibSuCsLCuw2Ub4THdy0EdVysbY8zX4oT0r6z88HwxQQAZ
	4A9ks0UPwJ+63/8t5vNNnClXTi9ETS0C8c4rNJmEH/8GfAKLblLShf4zuhkmAwFOFIMK584yn9B
	22X3LQD6lc4g0dWhoLUPoS5q31pKGqLeNSm8F3H5fZrLw4UYH34jzxG6HI7sdw5+ybsqqAmLf5W
	EZN65nify+8fXojCSXs6mkBYPrAXbkP1mJ5eyFi8yCGWlctlLyEOc9vkp5mnv+TdSRl7R1yekoS
	JLPJmOOX24B/UpqvETV4M+6rZKg/8YAwJR4zq3Krb6hwFxrsX80TMjcBry5a6Ql/EaSf/tC14ab
	mTnW3eNdA2Kd7eqJD3a/XTgtByACuVWvjHQfcLr1ZqeY9yunz22SCukdWqM3aaAVGavgA7zsYui
	zqgcr06azqK0dJtugsW62BbFRuueAKiSNUcsH9if1NoqqO/pu7UXI/VKI2RPRasRBGljO2bxUmM
	KEzJs8uV4r9Ahj63J6BFnbNgpf2PelRBN4e5+51xEqjA2fuLFsbizfS9TG3asDGdDdv5yqNAxUX
	LDEHN6OmDLnhFlUPQ8d5Ps2JWNzyXSfR/U0=
X-Received: by 2002:a05:6214:4a09:b0:921:91b0:b6b5 with SMTP id 6a1803df08f44-923fc14d81emr67944756d6.50.1797177164157;
        Sun, 13 Dec 2026 07:52:44 -0800 (PST)
Received: from localhost ([70.8.223.26])
        by smtp.gmail.com with UTF8SMTPSA id 6a1803df08f44-92407c9fceasm15977826d6.42.2026.12.13.07.52.43
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 13 Dec 2026 07:52:43 -0800 (PST)
From: "Peter Graham" <petegeeg@gmail.com>
To: "Ming Lei" <tom.leiming@gmail.com>, "Jens Axboe" <axboe@kernel.dk>
Cc: "Jonathan Corbet" <corbet@lwn.net>, "Shuah Khan" <shuah@kernel.org>,
 "Randy Dunlap" <rdunlap@infradead.org>, <linux-block@vger.kernel.org>,
 <linux-doc@vger.kernel.org>, <linux-kselftest@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>
Subject: [PATCH v3 0/2] ublk: clear UBLK_F_NEED_GET_DATA for shmem zero copy
Date: Sun, 13 Dec 2026 10:40:52 -0500
Message-ID: <20261213154052.eebd759fb7418dfc@gmail.com>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Ming, Jens,

With UBLK_F_SHMEM_ZC and UBLK_F_NEED_GET_DATA both set, matching shmem
zero-copy writes trigger UBLK_IO_RES_NEED_GET_DATA and clobber iod->addr
while UBLK_IO_F_SHMEM_ZC stays set, failing with -EINVAL or silently
writing wrong data if the bogus index hits a registered buffer.

Changes in v3:
- Patch 1: add Reviewed-by from Ming Lei (unchanged otherwise).
- Patch 2: simplify skip branches to exit "$UBLK_SKIP_CODE" after the
  echo and add _get_ublk_dev_flags() helper in test_common.sh (Ming Lei).

v2: https://lore.kernel.org/linux-block/20261213140524.2c30e5e4cc5ee07f@gmail.com/
v1: https://lore.kernel.org/linux-block/20261212135407.39d9568643f774ff@gmail.com/

Tested on axboe/for-next (c75841263e0c) in arm64 QEMU with LOCKDEP:
test_shmemzc_01/02/04/05.sh pass and skip-path cleanup exits cleanly.

Thanks,
Peter

Peter Graham (2):
  ublk: clear UBLK_F_NEED_GET_DATA for shmem zero copy
  selftests: ublk: test shmem zero copy with NEED_GET_DATA

 Documentation/block/ublk.rst                    |   4 +
 drivers/block/ublk_drv.c                        |   2 +-
 tools/testing/selftests/ublk/Makefile           |   1 +
 tools/testing/selftests/ublk/test_common.sh     |   4 +
 tools/testing/selftests/ublk/test_shmemzc_05.sh | 132 ++++++++++++++++++++++++
 5 files changed, 142 insertions(+), 1 deletion(-)
 create mode 100755 tools/testing/selftests/ublk/test_shmemzc_05.sh


base-commit: c75841263e0cb922c363806750f22f962f2aa123
-- 
2.53.0
