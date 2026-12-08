Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796725439;
	b=Txx3lBG5WWabAJ0cnRZg7fgidsNlGCDC7QCt6GsD3MO7nJCgIhQlRub6hZqxXW2DsLJv
	 epZoF1gzbxXgK3cJtPsYZrlUuOkTcmVgnD73CW+IeZMGMSJbYP4gJlPOEbUIpdA0ZakVZ
	 pcQbrAKOCCiWTUhroyUdhnMiqKhan6KoBvwMya094T7ft47g3K0SEXf7bvoMsQVptYJVE
	 naZAXnlEO9hSzbEa6A5LqCPxxUl//C3fS3vl9YnBfoPlQUZ9n0oMqZPAYMC4FSDldOhBX
	 u50sR+eexiYGD+bfUIW9dbOl1DUjH5lkv5tgExay3CusDJEtB0AszXk/dqgHhwvzzxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796725439;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=T3j/KAabZIjkvknSqZFnSleFvOxyNYDkm7/QkrAm39o=;
	b=iiZdYtkuGicz7z2z7JY+G4Z1boQK5t5oALMsb4dp4iJZ54NlUv9DU9kC83enNJcx89NU
	 ZG4ZimsUJ8toot5IRUcwMlGhFGrdE699jkcDL4OS4PJp1JKy1mbtLM9ens8pB+V9NxQ3T
	 dejkBq+dO9Ssy/rHn9WL9uxi555igALM6sLcQca1lXkUwDq2mfsx2ox/TfbG9ArdcQ1rF
	 q+zxfvudslt++jjXXdC4e9983XF1/JKV4NrZyfYVLDcPj9ubUQsVM1j5KokLasancBXYb
	 clBok9z1qbFvMeY9JgFtGob2iDu82XKXuXfiy+hfYzuPggWJgAjJb2M1XRr2jK5X+yg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=efc3uV2j;
	arc=none smtp.remote-ip=209.85.160.52
Received: from mail-oa1-f52.google.com (mail-oa1-f52.google.com [209.85.160.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A93DF606A31D
	for <linux-kselftest@vger.kernel.org>; Tue,  8 Dec 2026 10:23:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A93DF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=efc3uV2j
Received: by mail-oa1-f52.google.com with SMTP id 586e51a60fabf-483a66818edso2197403fac.0
        for <linux-kselftest@vger.kernel.org>; Tue, 08 Dec 2026 02:23:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796725437; x=1797330237; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=T3j/KAabZIjkvknSqZFnSleFvOxyNYDkm7/QkrAm39o=;
        b=efc3uV2j6gy/ThQm2ME3vB1E9Gy01/PMQuG5hYeQQlUdOMFkj2jgYiFYeEuZCvUtzd
         7Glr7jAPDaElZxBUguhLXutBsOP7sOzRVX7WOL6uJMXJXotR0+39rQyqIteZN/uclK2N
         ntabEohXbU5dSgUuWN7196OQd4Cc0iK1mkLsdi85rEp83GFYTdklcRPlMBQ0DRfOrnBT
         jHKQaqjHFDN6D8piN5JWVlB8PZJkxGH3e41CGAvGEZ9kDbZSDQkF3vETcuqYpe6qgd6F
         RXb58epN2eSRQ2KuWDFlybk5U9nhE40u4kVGoiOuDMFHfdTD+ljT4a1GJK6kY+F16lf9
         P0TA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796725437; x=1797330237;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=T3j/KAabZIjkvknSqZFnSleFvOxyNYDkm7/QkrAm39o=;
        b=Yoq90I8PPkAo8qGzW8f7vW2dcGzcx734lfwq6tKAfhbLdhstLgJUrlZ+zVysjBfM+A
         jiN46PrThqnbprZqNFy7ueZv7/yHaIPmGzmMgg2MOLwwrr6HFbg38olk1Dp8XDBbR6OZ
         JWjN7iXaI8CApvvZ4QwTxJMYdQVcSP/y4yvQbfABlrYnOEyPwX3MXBHKQDbpZwkBYOPI
         ivnhjCW2Ac8r0PrIkSQ6Tv5OKRnQa/UJcsgLVlWbk3a11FLtRvca5FqKuI/8g1dr1XwM
         iJNlfNrdJRSigSK1CrUntJat6CSANXb9pdyHpS1yy84MbKl21ytNhxSmfddAp+CNtXZ1
         T7TQ==
X-Forwarded-Encrypted: i=1; AL+hErGpyVpEK1jlJgASO01iPBubJWSIf1xG71ln6fdSEy2uRdxJv6PmtXyFZgcCT3iJPfPqL+tSHFF3EpQ6EGFiAsk=@vger.kernel.org
X-Gm-Message-State: AB4q+uE3zF7eNoZmClz+xvKWCyIFkAFtm1RhvWx6oUroHROV/Edzrb/7
	68NF/q44PtbDSFDceO552HBGh82iGgTUI6UB3C2GJ/3dI3bYud7Xx2Ec1X0NFNC45zo=
X-Gm-Gg: AZFdTZelbi5R+LEYlbmwb3VJwDBml0fJsrnmvjLxxsxzUlQFJHwmF/96E7JncG60DEd
	fJ/lsVV4hmP+scjHjUOuvCsuoYe0ZzsRweg9LQHPZSJQwlL8PCp03XuDq6fDxy8jiGQ+IhWIdWb
	9idXH222yUxkg6Vk7eqli57jvqWhUGglA6IFyM7qZcb9Kja9Na2NTHkWjsYuPsr8I8wiFJqja4r
	cLVpXqlFnZ5LiTafyWp7p+DK65vGAmPNzjLJc29ia6bxjz1Om8CndzxSy13EsHKhkKQLI0pPiRX
	jRTrFYRnpZUkEVC9KhJeJ2CJUeSRQ5DQAdZv7s88Cez+DV/s+6nUajNVk65ZlVgAwC3142SNzT+
	1BYTRM7rjCYHDZ8jfOWorejKPaIwbufWMhNWgWmClJJJ8SqtbzAvtCYs/aWj6ZYtZA0/c1p2BtE
	nzMkWBnmHmJ1NW56AD/TfuduQUa+2sKie10aCJckI6ofHVgDORl4CfluKpFpcZMD7CZZlRGIWNl
	Wv6uxS9BVsCmjinIp1glU6JTxDEIg87hToG03KW+nwgNmxcCSF2xbOES5wIPxVa3i6+A1NwtQUa
	Sq+Tn51E52Npo27z+H6FaCxH6n/uVfWswbykLCt6iAzAetPlg23VweuiAlcTIvO9IYhEj2TbTY/
	FaF7ueJtZHiDYGx74cTCgxiJ+DwvojqK7Pm1iOB9+llY6SK5uo/Qo/bawSQ==
X-Received: by 2002:a05:6870:179e:b0:4a8:26f9:d217 with SMTP id 586e51a60fabf-4e3d1834490mr10923681fac.1.1796725437597;
        Tue, 08 Dec 2026 02:23:57 -0800 (PST)
Received: from fedora-laptop.tail348456.ts.net ([172.245.82.59])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4e3c097ada5sm9221935fac.12.2026.12.08.02.23.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 02:23:57 -0800 (PST)
From: Ming Lei <tom.leiming@gmail.com>
To: Jens Axboe <axboe@kernel.dk>,
	linux-block@vger.kernel.org
Cc: Ming Lei <tom.leiming@gmail.com>,
	Caleb Sander Mateos <csander@purestorage.com>,
	Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org
Subject: [PATCH 0/2] ublk: support logical block size bigger than PAGE_SIZE
Date: Tue,  8 Dec 2026 11:23:46 +0100
Message-ID: <20261208102350.744321-1-tom.leiming@gmail.com>
X-Mailer: git-send-email 2.56.1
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

Hi Jens,

The block layer has supported logical block size bigger than PAGE_SIZE
since v6.15, up to 64K if the kernel is built with transparent hugepage,
but ublk still rejects logical_bs_shift > PAGE_SHIFT.

Patch 1 follows the block layer limit, makes sure that one logical block
fits in a request, and adds the read-only feature flag
UBLK_F_LARGE_BLOCK_SIZE so that userspace can tell if the limit is
followed before setting parameters.

Patch 2 covers the logical block size limits in the SET_PARAMS selftest,
and teaches 'kublk features' about the new flag.

Thanks,
Ming

Ming Lei (2):
  ublk: allow logical block size up to BLK_MAX_BLOCK_SIZE
  selftests: ublk: cover logical block size limits in SET_PARAMS

 drivers/block/ublk_drv.c                      | 19 ++++++++++++---
 include/uapi/linux/ublk_cmd.h                 | 10 ++++++++
 tools/testing/selftests/ublk/kublk.c          |  1 +
 .../testing/selftests/ublk/test_params_01.sh  | 23 +++++++++++++++++++
 4 files changed, 50 insertions(+), 3 deletions(-)


base-commit: 537338f3ca7edc90776bd6d48cb4b38dc3da7aee
-- 
2.56.1

