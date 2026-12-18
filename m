Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797556528;
	b=oPXz+pXRKIcqMvsgqRvYrN0pUB/uBR/n+lOrRg9YxuFjlXazCYW9DszLGVzJHiUVJiMp
	 ufD92sV388q2Kzmlfe/DC5qryz5UQirPyJlC/tQUr357zNlWZSaWUGvOVOL/TN4VbUNfc
	 IpA8RWeQxjGyxrm0zIfjicTHSodx4mkcZmXrky0RqKQRzibrucm1aiL+C5ZqZ0YrN+mpx
	 +9tyasxjc4UaSNDh5kVOh71OyQFWGDD18XkDEzh2BUsJApveDnkkbqYJhLhvRxyNPHAHE
	 QRcS7GpYBLJmM8sNXSoszb2uwtOA5lhBb9HMpIpCrYKUTgRsm1GPeqMETdhB+3UGbPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797556528;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=b+TbHmIJQQvfFCAzExvu54ZGd/A5fiBIk2rzWYyDcqU=;
	b=XkTd5aH+uum/8veVF7Cv3u19MWiI8nqC3hZwzl4UdaG8Z281PXCKgHTfTohTskAeU61c
	 ffMvyjrAWbJjuz9uSIu+rA9w2Uo7gB9Ty549qWk+PZAyF5DZmc3j3NU5yVk+xL+PenPzK
	 bO+JR+Qwl/aXemuRZgUi4jNARvuRmVqriCiDhQaCga7LbjgRwzLMQtcT0rTq6OvFENnCw
	 qcjOJhA1cPhP+YrGyuTgmIrg2FUIRDO0zbw60O7KtFRFdgXRYEjXarhwU4BOJ/3xLrbkP
	 I6UniNvVT8OuS0nC72HfDPHxwg5vI9lin7wccgHQ87ZGs5/1iSj2ramHC12KvUfAq/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qSIbifTt;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3D9A606A338
	for <linux-kselftest@vger.kernel.org>; Fri, 18 Dec 2026 01:15:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3D9A606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qSIbifTt
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38699cf08dfso2036167eec.1
        for <linux-kselftest@vger.kernel.org>; Thu, 17 Dec 2026 17:15:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797556524; x=1798161324; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=b+TbHmIJQQvfFCAzExvu54ZGd/A5fiBIk2rzWYyDcqU=;
        b=qSIbifTt0k+5VsUmNqVwybwuHDsUHMTXfMP+aV2QrEfC/jRaBc5xBTvKKHs3juTnkb
         d5tdZjmN52P5ENQD/VTWFdMj2qbUSPjVIX3zNkjT5WpE95wbG5nAYKg3rQU/8YUhvjvC
         pT+dSSY4NjtxVZDn+Ayp3ra0YluYR65gRE5+3BxshHSmMLb8M3aLMC+vM5VugBnz2HTo
         DA0/iyQWJW5F7csxsqeW6++K/wL4RiJzzN5PT0A7ingpABVMyURNLd3XOgZ4D65KdCft
         hqUyhFmqSCwJ0JYyLd3HPV1HqcX6FmWVIDC8hJy2xMBSPKYFfuFOcsP4/HWsH8QYrvtg
         LPhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797556524; x=1798161324;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=b+TbHmIJQQvfFCAzExvu54ZGd/A5fiBIk2rzWYyDcqU=;
        b=wk5PbMP+QSwLRkwETjudSij4NL8DCaY/vZU2ohYfAaN/VHW5Y51WA3b+a6oksk4Zfz
         8+Svv8bfdGsR/N81FqmPdMlE2I0jBFuvQYdtqCKIhZPEDlmadNnfV0pHXxboV0b6hONB
         Wmn2WRvNJ0ABhyRPOJV9Mq8b503d8iXaOIZC9oQ/EvqJr1h6Uil3qwreMIUtn1VfHU3j
         N74dckqUvmjhtdb7A+CVlpakjQXsCpJH5GMOrnWPaM97yrIOGISMxO1riDhNAKQFLCRe
         /zNqpy4wsnYvddYoXzsdrZkh+IspCzCrdlqkV8Xz7OqdMfOn2Q1hjF0/SYurAI0072SR
         pjiQ==
X-Forwarded-Encrypted: i=1; AL+hErH4WMVYCWuXNoqz3wJ7Y/wQAPVTeksAq/PYbUMozV7lS6Nr4YziYb3dEixQoIpq/iwXjFalQhT9/45dozrhJ9c=@vger.kernel.org
X-Gm-Message-State: AB4q+uHjNWQxkUCx7sjuo3z/w+N7T0S/XFU7yGpoRufn3GG7xsONWWjf
	9RkImCh2MX0gGIlGFmiTdpn+XkqsOzSV8TXvJEfbg4HScCqYHa8INx62RpazpQSU
X-Gm-Gg: AZFdTZccAYtOMhW0mTeg72OlVTp/AkN4ErgVVGGYAXiRzv0250L3aO8ldafHjRtLJZ3
	n7BrF3WwXxNkS/jWfm6Ix1a8rb8a2Za+VW0jfgCLji+SuqEqH/QPPyV2qUSbFDgpVwurgEF6i5O
	sjf0HskbPjVZC4G/pKvxY6ZktV9BB2s6Zm3P0z6jv9OAGkSsUm3lqXORayA0N5bkEGNcbnY3xpI
	qZmFcRTCd3/Yed1bUM8Ru7TGCB2LwqhP64gfrFfEtzgF0V+ncPlH5dMf2VA9JLINaMFnpDU6V+E
	RiWCPBaBxG9pehivhTU0RM4RqYINWH6Jhhkcy9GsFPJLzHKFQzzNsO82LRAieRVhTOwlfEwmU5S
	zFBkp4KKX/XPtIzK4e6baeaBg5NYfu5edy7PdF++mhM1o56akatJcXXREuQZyXeuBMHm59nZpl4
	oO3n7v7nFeXGoSf8tb/5srHYFJ2dy4H0xQ24ckw1cy7Ctoq2L2NHPxrFWC/CDTGaqZOAGG9EO8A
	mFewt+HsHYNZ1z6/lwwBiKYnDymZlfBbxb0LhIXjbACfDBrC6VzhjxkMgeJdPo5AYTiExyv9zz+
	atI7qnAXOlYh6P7xB4Eo7jqwDlFUVY9FLsqcoRC538c6tegw9Dz8jLA3aWJSisnNLTg07q7/bld
	REOupriwbUXJ1eLTk+gOUuWwGhwUzX1AIDzHj/RvpYmSv2a784C2/cOh500T7ug==
X-Received: by 2002:a05:7300:f60b:b0:386:d0f0:5f75 with SMTP id 5a478bee46e88-38a725a0f93mr4505139eec.6.1797556523847;
        Thu, 17 Dec 2026 17:15:23 -0800 (PST)
Received: from nugod-NUC15CRHU5.tail9f095a.ts.net ([218.237.104.87])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a60b81sm25979987eec.22.2026.12.17.17.15.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 17:15:23 -0800 (PST)
From: HyeongJun An <sammiee5311@gmail.com>
To: tiwai@suse.com
Cc: ivan.orlov0322@gmail.com,
	perex@perex.cz,
	broonie@kernel.org,
	shuah@kernel.org,
	corbet@lwn.net,
	rdunlap@infradead.org,
	vincent@cloutier.co,
	linux-sound@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	HyeongJun An <sammiee5311@gmail.com>
Subject: [PATCH 0/2] ALSA: pcmtest: Test HW_REFINE on a mapped buffer
Date: Fri, 18 Dec 2026 10:15:13 +0900
Message-ID: <20261218011515.3088155-1-sammiee5311@gmail.com>
X-Mailer: git-send-email 2.43.0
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

Commit ad28d2f607d1 ("ALSA: pcm: Serialize and check HW_REFINE ioctls")
made HW_REFINE fail while the buffer is mapped, and PulseAudio broke in
v7.4-rc1. Commit f14f5be3c9e1 fixed it in -rc2. No test covers this
path, because pcmtest doesn't offer mmap access.

Patch 1 enables mmap access in pcmtest. Patch 2 adds a selftest that
sets up an mmap stream and then queries the parameters.

Tested in QEMU on x86_64 with alsa-lib 1.2.14. All 11 pcmtest tests
pass. With f14f5be3c9e1 reverted, only the new test fails, with
-EBADFD. Without patch 1, the new test skips.

Prepared with Claude Code (Claude Opus 5.5).

HyeongJun An (2):
  ALSA: pcmtest: Support mmap access
  selftests: ALSA: pcmtest: Test HW_REFINE on a mapped buffer

 Documentation/sound/cards/pcmtest.rst         |  2 +-
 sound/drivers/pcmtest.c                       |  3 ++-
 .../selftests/alsa/test-pcmtest-driver.c      | 25 +++++++++++++++++++
 3 files changed, 28 insertions(+), 2 deletions(-)

-- 
2.43.0

