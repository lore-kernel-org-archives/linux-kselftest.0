Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797715770;
	b=S1e4/oEcL15cx0PwU3xI5ne3cJ58UwGawUzZzGGIak+ujSD4ht4LyXolytPEg0B/luiF
	 KqOWklkn0C/huBnimrg/EuHUad8l4vi8FtDqNJEMGN+2YrLu2Ra7WNJtmpYmPeOBpi70m
	 foWXXD+djJGl5K951yz4OGrFeA0YA6zckStZhFgch5W6rcTFW8hHUXnELXjGK2u02Wv9d
	 v4+wUYNUc9WON6i99arzPCBURqAsLHO8YJyGKMqedO2XaX8UVNQR2bVWHekPbebZL+piO
	 x8yxorBvmVQ4WQOPbW9BKB3LMnIFXMjWFdLgUCT/cbHF5bzKq4Ini3ch302zCbJzr6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797715770;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=paXXpPQ02m28HbRvS3dkDBCZsIPfIJclAw5+5pgkFHo=;
	b=Ryg1dTcHGHs0PmOu75T7RjdvD0Qt4dsGP6Mv8330+1mmlTpabcpfiKWw8UeSmIWieHwg
	 Zq8ScZNV4hsYeVxNfNI5sl66IKz0sBcDuRTvDSWsnriAdG08NRAJP56BobXXf05IbZjI4
	 28r+pHpPK+L+pTuP585jq2RO5RCX7tAdCqIA/i0ukl3DtG4jmkWv9J056ztUGuSUgwwjG
	 EuayXhq4VYdUHUmIvLq9bmu4o5OWWH2FmQ1MBp117jX3qfgEz5i2ovU/r9PywnV5n5bJS
	 ol/Q3hyG6AgvVIvDmjKq2QOvr6FJ3Yq8sdevUv6HgMGNEPYmrekxVCzeQFPNEQN71QA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=Fx2saCQI;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9824A606A332
	for <linux-kselftest@vger.kernel.org>; Sat, 19 Dec 2026 21:29:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9824A606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=Fx2saCQI
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38a43c0b706so5015173eec.0
        for <linux-kselftest@vger.kernel.org>; Sat, 19 Dec 2026 13:29:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797715769; x=1798320569; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=paXXpPQ02m28HbRvS3dkDBCZsIPfIJclAw5+5pgkFHo=;
        b=Fx2saCQIwFbrIAYcVXJciaCnYhKWzb4mzKhiS4MabdS3e0Jd5sEeArDaLZjN0G9qj5
         ZK9ALYgVfjJv1dfja0Zgcfv0mw13D42KTii2t0WPn4Bt0xQ51RrNok5wLOkJuTDcQ3BS
         VtrOXKROk+yE1eI6LCB4JJXTOB5a3UUfwdccxQjq2JE5A6v0bH3C6BqNiKr6vG7Veabc
         d7PLE7D5fEGtzp0AbiO3knb2Ht6fgV8gJHyxMO0QMdsDtbE7nT77orjf45WLL+Hy0Bo+
         jNLfN01lZntbndwYpfDEGMk6LiY0/k2Rjtcy5DCPfEDi0mPOh6QaYZsi+xtawWOVgbrB
         Esyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797715769; x=1798320569;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=paXXpPQ02m28HbRvS3dkDBCZsIPfIJclAw5+5pgkFHo=;
        b=aCzwAHkvloqsc5kaSJy0W9lgCHuCvt5SSp+B6OMuLr1j4q4hExs26ndPPAiRTKbpJI
         cfDJjjX00cQnVD0gH25pSHKGHchJHFNm9q7wLkMMPQGJmBRzP6znh/ohvkeCQt0aTZQk
         SCaxIjENS+rtsEbOaJMJY1/aheXrBHVCS3pkzdqgYet0I5mA2Azxz6loe3+68RKXcmuW
         rP+4dyI3ReKMz/FMc4g/bf7xDIfbwUc3i6A1zumJ38b8XUiw36J5Kbupurfq9C/R6jRR
         J6AOE4toSqyIFilIIgTuOAA79QEAs3C79r0X617rPr24vla4DXorOFVgYxVA/LTJYO6h
         oFKw==
X-Forwarded-Encrypted: i=1; AL+hErETnxhLkUW9uByfE5YuNbegkfI7JnZUoW4S9xTEa2VPTTGh6RYZxg+dFIbdB8IBs8NWX1dwnAXwiubQRQUnHa8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFGeqQGvVmVlqri2HP/w2O+7waNjKvnTRaw/LRMuyTMU70soOq3
	RKnJHTOpofGHMGpFabrJFarIoy7LdJ+ywHIzNrJRgKIo3buQ7o8PnMWVSZPrzRQ1ktM=
X-Gm-Gg: AZFdTZcEeb921G1LGjnINF8KBNioFga3B3CN43tAmnJxvmEw8CSXujhgOCh6y0+HoKz
	sFfcs3bhlkPdPzGGFL+q77S4gkWu/6Z01Idua7+M5KChxDG7X7leUSY6oY+0DW0fib6/kc46Prc
	OxplhOQDUx5CjdYAqUsx5nzc00HV1KOQjgUf882wdfynrSRyE/dGseczCd6cQRWKQ8DhwLY7oQ5
	WW7qaKyMr0h9gDw9snMj+Adp+M9oRjEC/phcBPy4itMic25mJLMgCHcjAZ5UAa28P3CT389y8v1
	KmOFS61/1tlQ/vhPrhdQZNT4bkrABOlBxJLqq9nRFQlMzo99mkK5gzy7YSDKXXBs7k3miildKvJ
	vAQLkB/PUuKhdS83AqvaPCVt/aVsib8EsHXVxfdTAa8N/FcZxY3yQ/sh3wpLMS7xPuyp+8CEjAU
	iWf2IOcC1kpybZ7zvMUD82n6a3CHLholdtinw45PN0bFL2Csie0qtpLM8WImyRAzO09jYafSj5z
	fvpUrnb3LGRFcjEmU28vukDxUqwUH3vDy3dTjdS60QYz17veDLyhmhLKIhCxe/5bUcbshWF0cdS
	hw7xscAUfyCcZNfqwcAUHs8qtPEHNnnwDFdSMD9JGCBpdTz4JMQCrLnjuxogx4cZCajSpJZBraA
	JaRhai8/go1EPaSo5jelWi7qFygIkz5yFkqcBxKFnt8WQnQ2o8E10NOfIqILqYkWE9b1OfA==
X-Received: by 2002:a05:7300:72c3:b0:38a:3d57:ac0 with SMTP id 5a478bee46e88-38a99c8bdbfmr3760366eec.0.1797715768623;
        Sat, 19 Dec 2026 13:29:28 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a394418sm9020621eec.27.2026.12.19.13.29.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 13:29:27 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: Ming Lei <tom.leiming@gmail.com>, Peter Graham <petegeeg@gmail.com>
Cc: Jonathan Corbet <corbet@lwn.net>, Shuah Khan <shuah@kernel.org>, 
 Randy Dunlap <rdunlap@infradead.org>, linux-block@vger.kernel.org, 
 linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261213154052.eebd759fb7418dfc@gmail.com>
References: <20261213154052.eebd759fb7418dfc@gmail.com>
Subject: Re: [PATCH v3 0/2] ublk: clear UBLK_F_NEED_GET_DATA for shmem zero
 copy
Message-Id: <179771576737.1184632.5697376169841825704.b4-ty@b4>
Date: Sat, 19 Dec 2026 14:29:27 -0700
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
X-Mailer: b4 0.15.2


On Sun, 13 Dec 2026 10:40:52 -0500, Peter Graham wrote:
> With UBLK_F_SHMEM_ZC and UBLK_F_NEED_GET_DATA both set, matching shmem
> zero-copy writes trigger UBLK_IO_RES_NEED_GET_DATA and clobber iod->addr
> while UBLK_IO_F_SHMEM_ZC stays set, failing with -EINVAL or silently
> writing wrong data if the bogus index hits a registered buffer.
> 
> Changes in v3:
> - Patch 1: add Reviewed-by from Ming Lei (unchanged otherwise).
> - Patch 2: simplify skip branches to exit "$UBLK_SKIP_CODE" after the
>   echo and add _get_ublk_dev_flags() helper in test_common.sh (Ming Lei).
> 
> [...]

Applied, thanks!

[1/2] ublk: clear UBLK_F_NEED_GET_DATA for shmem zero copy
      commit: ad78e89530c1569bea8004a43c31213f9125351d
[2/2] selftests: ublk: test shmem zero copy with NEED_GET_DATA
      commit: b4157e095cd34c055d821541deaec9dab2d71209

Best regards,
-- 
Jens Axboe



