Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797170962;
	b=e7todKrM3vt9XFRDGBVdr1NtWhahW/Zk7VoMvTwBNTfjlt/4MnStxEO++rpZsjtxNeZI
	 d+7CFkcm+L+aOFjx9P634VFNpY/6BJwoeplMkDZqqWpjVgJbjMDLjiTphmLtjhBBUmpmm
	 Lf3FQHvahsKavsHzB6bqz5sdwBtoxnWdJMTE2SbyH+B/bCOYBH/dH4XFqox5+QscMXbWc
	 /7SvhxV8798NzTZzV+Qf0OMEs6nOSH7jltz9b1OZC5wMJ7+GvJUa9b3x5byqmyVpAWoqK
	 FM+blhDRX2x1tI8cC735jUYVJeDBHs3e3ctxvZS9mBQaWavSxRjzCZ8VXlp/KDFgeEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797170962;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=xIRxOm2eWExviF2DRwFflLrSVaxeJw+rOIBY655Ut+Y=;
	b=yjCPVZZTgWoHfqf361yRwRUwzXr8YmZaVYMknE8wtInO9OdK0dLsqeh5WIuRgde7LoPT
	 YBSsKnXb2KZDEDT12Tn0DYeuU2x1Q+/cCXkGM1UQE/NQmrolbMrHdxUyuNEtDT7NVYqxW
	 1oqL923wlkWfYztp6qxpqlxeuCVfcTS8f7wPZ0R32fzCb8jJ3fO2c5a/HW+/d1QTuypNw
	 yxEzrlDYxhDJBmqoi+d+lV9SlVL77OLYEmgl3Ls9gCpCSiaTiNPj1g6znoLcrg+RRbDjW
	 /GCiGXbyPfbhN1St/kCriya/nHQtteao/8fYnqYPMlVvwxInhI6mO01QUNi+bEYYoXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TjHT49g0;
	arc=none smtp.remote-ip=209.85.222.175
Received: from mail-qk1-f175.google.com (mail-qk1-f175.google.com [209.85.222.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BE6A606A32C
	for <linux-kselftest@vger.kernel.org>; Sun, 13 Dec 2026 14:09:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2BE6A606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TjHT49g0
Received: by mail-qk1-f175.google.com with SMTP id af79cd13be357-94a08e4f95eso243042285a.1
        for <linux-kselftest@vger.kernel.org>; Sun, 13 Dec 2026 06:09:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797170960; x=1797775760; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xIRxOm2eWExviF2DRwFflLrSVaxeJw+rOIBY655Ut+Y=;
        b=TjHT49g0woO4l+zbOBGkUrXNIBRqIVkp9Wg3WScuafEfLSuzf5zpoA07kYwDJw1aAr
         VZMcow3PQ3ru0Fyw+zmvVBgfoCF2CP9yThl8ttkP4WEILAGqkKHH31GCaAudEnKSVzxU
         CuDPSHhAQjcU7h3vU6AdX4u4wTRFUKsOdzDTBoeUI3J/WJ2bE2W7lFFd2s5gwETEVaSL
         pZdc+2zDRTENQFgxv7QwdRvhpvTtbMPGI3KM+QGmkCVh3MsCgD7Hyt9hDYlv4StzpUbr
         1+3FNHAKRUrGI0d0tuvIjQ8j/VCrwegzHxiDstXWAhZWWvt0pPIsIXm9O/61alfjvhl0
         Ov5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797170960; x=1797775760;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xIRxOm2eWExviF2DRwFflLrSVaxeJw+rOIBY655Ut+Y=;
        b=VJmERSEP7/xr5ddk6UR2svTLsmL3Z9Mn7JsICmYGFa7MOVGuz77iOCZ9ZDe0hLo6QY
         0FBhVGl0+KrRO7cLoclCE5+hS0BXeDieB2uem9jmPeUjoaK++GOUeyNxh48+iF6NarQH
         dwqnkxaoXcViR4tCDtblEE7+GtIONLDoplza39yHXz9erQoQCijdJf5xmYE46AE1/GLe
         xjVwepnB210ecTjutvcCwBIlU2ZDQC6aPrBCvEjRZN5g+wz1dpVuB9eRxCuq7r+HeKTo
         DRx0ZsnOGyCJWPinB88IjUS7ZBSdpmjE2YMNKWbzssC0Ylcw27lxMdyvZkCXuHd6gBIX
         +MsQ==
X-Forwarded-Encrypted: i=1; AL+hErH4OLF0X0e39Yjt+DP/4tslR9nKLLWTAbnrONP0VPcx0epi7IkAsHqdrJ7xTLMaKSgmUhan5p8oKhetj5Rm4xc=@vger.kernel.org
X-Gm-Message-State: APuU4Z+fksKnDstn+iV9BnbGo8zj2x/l/CxnAOr0jadTbAo0DugdPzaM
	cnI0I5FUz9CNgvnNTwoiK5mmu43eIFTpv6VTNLS5cezSKMfYNh2ZFnn8
X-Gm-Gg: AZFdTZdCn/Ckz+CzYq45uEDBgrwpqmY7vBJrGZLNF/8FvMtcjO96aqojYGrARK5JdMJ
	I0x58uRo12AxqYeIEgjNybnGOOdlw3xY+M+WRpk18guvpwhk6WjZczsE8DwbLGAKqCYC6o6rf+7
	/wXUgSrv2YLOI5qFp+C1ab/sdiK17L4C7RZcedYPZJxaXyVj2HKej6Cv2HgA4TPk/XxaXJ2BGBP
	1tOHzmoE3UHtOTGBpn9iv9xPZELamS22WfZnrIjduWXZNs1Y+LwGa4yAHHHZ7c/R0gwE+LzaaFG
	Phvrmc8L2K8ywT7B9U/VDbp4Cft1EpFZxEC1QZxBDgaoOAlRD5wwYz4iKLUlH3Pr8gnpybXmTR/
	uF/7u3Tt3YdaKMGX2KLBCzJbfUfl6CB7+wiVt6vMaEdh60UDxGuTBjd8/4ePDUDLeqzbHqolqpp
	pjlkXlGmUHsi+RuIJybzuAK+ON2SoeZ9KngYAfSQJOkVoF35b01RXJ4yM7mLbgpGF9wp507Q+r5
	WoWWUI4mV6iHa2rMZO9zWxwW6gGcXkvTMX6aWYWEC6h6EScOHxj0hCyKp8LSECezB97M2mBe9IX
	au9U9gqz+ypyIWn2TBkgdmavPaNfaEPg6CU=
X-Received: by 2002:a05:620a:3944:b0:949:5872:be1b with SMTP id af79cd13be357-94b003b1b95mr644840185a.39.1797170959878;
        Sun, 13 Dec 2026 06:09:19 -0800 (PST)
Received: from localhost ([70.8.223.26])
        by smtp.gmail.com with UTF8SMTPSA id af79cd13be357-94c229b7133sm160444385a.4.2026.12.13.06.09.18
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 13 Dec 2026 06:09:19 -0800 (PST)
From: "Peter Graham" <petegeeg@gmail.com>
To: "Ming Lei" <tom.leiming@gmail.com>, "Jens Axboe" <axboe@kernel.dk>
Cc: "Jonathan Corbet" <corbet@lwn.net>, "Shuah Khan" <shuah@kernel.org>,
 "Randy Dunlap" <rdunlap@infradead.org>, <linux-block@vger.kernel.org>,
 <linux-doc@vger.kernel.org>, <linux-kselftest@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>
Subject: [PATCH v2 0/2] ublk: clear UBLK_F_NEED_GET_DATA for shmem zero copy
Date: Sun, 13 Dec 2026 09:05:24 -0500
Message-ID: <20261213140524.2c30e5e4cc5ee07f@gmail.com>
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

v2 (per Ming's review):
- Clear UBLK_F_NEED_GET_DATA in ublk_ctrl_add_dev(), note silent wrong
  data in the commit log, and document this in Documentation/block/ublk.rst.
- Add test_shmemzc_05.sh (loop target with -g, ZC and fallback fio verify).
- Fixes: now 08677040a911, which enabled UBLK_F_SHMEM_ZC in ADD_DEV.

v1: https://lore.kernel.org/linux-block/20261212135407.39d9568643f774ff@gmail.com/
Review: https://lore.kernel.org/linux-block/ax6KXbBCvkezCJIq@fedora-laptop/

Tested on axboe/for-next (181ecfccae89) in arm64 QEMU with LOCKDEP:
test_shmemzc_05.sh fails (-EINVAL) on base and passes patched
(test_shmemzc_01/02/04 pass); standalone repro confirms silent wrong data.

Thanks,
Peter

Peter Graham (2):
  ublk: clear UBLK_F_NEED_GET_DATA for shmem zero copy
  selftests: ublk: test shmem zero copy with NEED_GET_DATA

 Documentation/block/ublk.rst                  |   4 +
 drivers/block/ublk_drv.c                      |   2 +-
 tools/testing/selftests/ublk/Makefile         |   1 +
 .../testing/selftests/ublk/test_shmemzc_05.sh | 145 ++++++++++++++++++
 4 files changed, 151 insertions(+), 1 deletion(-)
 create mode 100755 tools/testing/selftests/ublk/test_shmemzc_05.sh


base-commit: 181ecfccae89a50d97cb56ff263bc89a30507c4d
-- 
2.53.0
