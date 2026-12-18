Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797556550;
	b=XpCAlHUmMl2bwI6l0kAEngtAFk7bfEAvRqNRKTq+Uu2ZxMjXcA8MQiVE/KGNnH7r11xA
	 xVoPUK0G/qBT7PP19LWsYfck68CM+GuSmxyL2tlp0Gs3tBVS02UxyzUVcNsPHFWDTPvwB
	 +9TUqbz2yvoc3a5FN2RfipcXmhTxCQR9HD54xZaUEyr2ChuiFTYiwSanElAmq6M60zp5u
	 BCC8Tf2XdYfkZ+orsK3iJUSm8PtztnnQr+1g4qJOQuT42wHIntbotFhtW4VDAoiAEyICD
	 0P4ZRWAcEtG2JRLF7iBQV9gFTlI9ogtIXekeId9H4asqNxCJOY0srFw2nJdyNyny1+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797556550;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=WJ0nQcEfG6Drnm1psvsWkI1udeeWjcdgBe2HWhFI6UA=;
	b=3UPWQx4WHAE08jLWmnj6MJxuPDvqbXP4vwCOIum7pNrTE+kBvAqX5Y4B1Bee8ZcnkPh9
	 ZpGb5vXJSCkZeYe8joVWEX2jZtS2uGdLgleFyMDvK3hzuQqTDiefa4tpHYvKUqFPd5Qa6
	 mQ0Sbsk1jnaapkdP+3W9cps9mtzCggCE/7LAbvHx7/VuGFPciVMwR34dGyxeMfXVKOUb9
	 Ze+9f8eyJIzjTQ2BMdyD8/4JcQAwvw7XZm/0R2A2/a4YWJS67putCYQ5s1/Ds7UZGq7+q
	 j3uAPASAK6NkfW3lYOGgZXub5MSxGjR57mH4ebii5FaxbYWr62xr+ON5MCR4NlwLNNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="xg/W095M";
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A0F0606A682
	for <linux-kselftest@vger.kernel.org>; Fri, 18 Dec 2026 01:15:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A0F0606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xg/W095M
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38692f62b22so2494976eec.0
        for <linux-kselftest@vger.kernel.org>; Thu, 17 Dec 2026 17:15:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797556547; x=1798161347; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WJ0nQcEfG6Drnm1psvsWkI1udeeWjcdgBe2HWhFI6UA=;
        b=xg/W095M/XGGqWvQD2bc5ZsoZz2dekHQZ/TW+RYnijjmBE6xCdv+GPCTiuY6FjTp2p
         YNyO+bP27xYwRznoWhilY/PZ4Ch1bp+jGacOK5qFcctnRwo7qJ+aF+L8qe1nzzPwe5mp
         smgEoS5nCf38DFtyS+ZJEivmQ0fRTsWtjIDuinzWwgKsA9CqgqmtHV6AJNLAViqMK2Ki
         zO3272T9CwN+e+jC/gx8lYVDnwnrgRB3aVgxHwoFjxzl/xN9Cam5k6wWEtIFkUFVatZe
         +/g4eeUh0iM7Fn2VpIixDmHnvyQqnCYS2LxF+CpylU6ADdmo6l+Rd7ijeQDd+pJSc+u1
         cgww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797556547; x=1798161347;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WJ0nQcEfG6Drnm1psvsWkI1udeeWjcdgBe2HWhFI6UA=;
        b=UGjQgueVUJE+Ag/WkELOonks0OtcAzn+0tAG1cLLlFXIJRPhgkjy1ui9xatDpPwleq
         5iwRkXl7sQLc7gMRciv/SuLh+ITTS/5sD7fRtyAhDhRFuziMShl875hzNy2g6OLT7WxV
         6/SXsim5QDMuecVeXIEj5UGOtmKoyN0jx03lKWoYrsFXGkUC/yaQv8cfwi+wOy7oTj7x
         gSX2eeL2K74absT/tJ6D3/9TcgmpJcW1mhOqqucE/HVtfa1s/IPJw5WR/e4cHW7lzmwx
         1xYCQ+xvurYoqszcp0UgT/H9R9gTF8wU2uasMHhvXWSJI/3zpklBS4gRUxbX4WMAPYCk
         6Scw==
X-Forwarded-Encrypted: i=1; AL+hErGVni5gf3Bshu6svJmRuUDemuTtcDjtxpYkfr3Y0APU4BYjVHXLrv8B52xzDu22xt/+HH0wswLuRBHYkeDiPPQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGaOt3cgF34h+56PsgBm6Um+GrsbiRmTeNsnCmvb0HS2pAqJ544
	tPM+fyWTkLlZ8w8orNN3m7lV6IHWA0PyHBOPzX8tOdlE2YN4zspf8Lo9
X-Gm-Gg: AZFdTZeYmyrs1EO/S47yG7yAF4bCmAuLNW83yE/jmgdOqhEmPhd9jmQ2Ys2XXa11cCx
	SHFvbj0M5gC/2emDcD7qi0MXc3/61CYOoI9GNNePb3U6eaWl6gB9BxuFRCCQtDkDDieGF7pF78q
	SxBg0mpEe6mTJLXUWpTmKFm100BJDW7w6vEXnea5jLZds+8HGlyp2SPkMvBo5kYOkYy8eNpcCWz
	qTiBf1T88ViXHAeUFQH5YotAv/B4SzsaHFZflE50xtD7vAYwOg1OTik8IUezRm3Qc76/DzJW/pa
	RnNsAicwsBOENskI1wgmqk9z3AJRy/SPGm9xx3ewxAUWkOOZHy1oRw7MZQCffLIlU444gwdLc9u
	GP+Fl01TMznDcnF7IxcZHTEOrwK1OYqpyi56BuD5ceGJZw/MjkpHeYPiWNDWmdoy+Qb3cOU3X7g
	EgNM/VVBIZXtufazO1m4uieLU9pGfxiKoqlAY/4ZiztttBkEzHzTGdhv5X0y13+Lhn/Uo1FigQ5
	eMwaYicK0vmGZqrkAmAuZEnpcOO1aCHRYY7KVBHvEiGIcI47v3pZFHXYaKCiY6q2ZOIRGhbjC9C
	tuJOtTmkJx3TWRdgOgXHWO5JoF3IFnSIkmT5Cd6weDB2oW3ribLdWdbNS4ImM7zegiGEFPmC1wX
	gUDxMkXfTMdyM9tzsb0sahSC5MEIOLEUnZONNysgdyoDpfxUq/pJft/WZlO0T/w==
X-Received: by 2002:a05:7300:7fac:b0:38a:43eb:5cfd with SMTP id 5a478bee46e88-38a72598f19mr5244462eec.10.1797556547140;
        Thu, 17 Dec 2026 17:15:47 -0800 (PST)
Received: from nugod-NUC15CRHU5.tail9f095a.ts.net ([218.237.104.87])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a60b81sm25979987eec.22.2026.12.17.17.15.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 17:15:46 -0800 (PST)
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
Subject: [PATCH 1/2] ALSA: pcmtest: Support mmap access
Date: Fri, 18 Dec 2026 10:15:14 +0900
Message-ID: <20261218011515.3088155-2-sammiee5311@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218011515.3088155-1-sammiee5311@gmail.com>
References: <20261218011515.3088155-1-sammiee5311@gmail.com>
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

The pcmtest driver allocates its buffer with the managed buffer
helpers, which the PCM core can map, and its prepare callback already
handles SNDRV_PCM_ACCESS_MMAP_NONINTERLEAVED. But it doesn't set
SNDRV_PCM_INFO_MMAP, so the mmap access types are never offered and
tests on this driver can't reach the PCM core paths for mapped
buffers. Sound servers such as PulseAudio use these access types.

Set SNDRV_PCM_INFO_MMAP so that the interleaved and non-interleaved
mmap access types are available, and update the documentation.

Signed-off-by: HyeongJun An <sammiee5311@gmail.com>
---
 Documentation/sound/cards/pcmtest.rst | 2 +-
 sound/drivers/pcmtest.c               | 3 ++-
 2 files changed, 3 insertions(+), 2 deletions(-)

diff --git a/Documentation/sound/cards/pcmtest.rst b/Documentation/sound/cards/pcmtest.rst
index 351f1123b8e71..a31e7b08a92e7 100644
--- a/Documentation/sound/cards/pcmtest.rst
+++ b/Documentation/sound/cards/pcmtest.rst
@@ -20,7 +20,7 @@ At this moment the driver can do the following things:
 	* Report wrong change results from a mixer control
 
 It supports up to 8 substreams and 4 channels. Also it supports both interleaved and
-non-interleaved access modes.
+non-interleaved access modes, with read/write and with mmap.
 
 Also, this driver can check the playback stream for containing the predefined pattern,
 which is used in the corresponding selftest (alsa/test-pcmtest-driver.c) to check the PCM
diff --git a/sound/drivers/pcmtest.c b/sound/drivers/pcmtest.c
index 98685e6158cc0..75f03d71f8866 100644
--- a/sound/drivers/pcmtest.c
+++ b/sound/drivers/pcmtest.c
@@ -14,7 +14,7 @@
  *	- Inject delays into the playback and capturing processes. See 'inject_delay' parameter.
  *	- Inject errors during the PCM callbacks.
  *	- Register custom RESET ioctl and notify when it is called through the debugfs entry
- *	- Work in interleaved and non-interleaved modes
+ *	- Work in interleaved and non-interleaved modes, with read/write and mmap access
  *	- Support up to 8 substreams
  *	- Support up to 4 channels
  *	- Support framerates from 8 kHz to 48 kHz
@@ -147,6 +147,7 @@ static struct snd_pcm_hardware snd_pcmtst_hw __ro_after_init = {
 	.info = (SNDRV_PCM_INFO_INTERLEAVED |
 		 SNDRV_PCM_INFO_BLOCK_TRANSFER |
 		 SNDRV_PCM_INFO_NONINTERLEAVED |
+		 SNDRV_PCM_INFO_MMAP |
 		 SNDRV_PCM_INFO_MMAP_VALID |
 		 SNDRV_PCM_INFO_PAUSE),
 	.formats =		SNDRV_PCM_FMTBIT_U8 | SNDRV_PCM_FMTBIT_S16_LE,
-- 
2.43.0

