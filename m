Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797556554;
	b=DQkBSGRkZxkuodI1sYJgBuTOamn61bDk/wTD6lo5fMCIbCTbeEBYDoktzv+N1ZNtAF25
	 C/DkkK7pn5gs7Lcv6cM35gFVlsPjGvGdNJpDkCay+2wJHgDJKdhnVkKGU6+uQRCwCUnUo
	 u0J9K29fNBuqdfB3LZXDr7K2hdVVH0PMasro/T2ghUyU0VEKH6AIY7OwgdfUh8YmZZ1UF
	 +eM75ZI3vy3ehihcASM+jUfX3XJyxAZ45MSLUEbO60L+VOeIdwkxr2g6p12wB/jtWV2wJ
	 0JQPp+UJeN6aLW4gsgQe+fZSETdYvlFYJdzUL5Z0IeUObpobydRXI5DGK8ByEIC7PMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797556554;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=71eGnCJzi2QGzqYbuwmUrejwsbhBgKjVcEJ4N7xIUDI=;
	b=q4dSH73L1UjKrTmes1ysWgq+roTklb8E6gSUjG3Mecb7S4f60qc1QO+rLkpdMALT12Qx
	 FdmAhMERqv53KtUQjxA0b9NWEEdtM2QWt5eY5t4uD4vM6Qza12pXNWou9UCmGGKKzH7Lk
	 PWinZIJj2GMhmziSf+f8T8KD8FUow4C2mMde0iR82ASqfLvGUsfe3e9lKhjL7Nr5kdDlr
	 GUgQwecE9z8mFMts2X2AtREKLvzhd8fL2GKvI44KMOD7ydDp9xgcc8gcoiPEocaodgGvv
	 c5YSgKoiefds3+jo560krTIHT7vidEpEu+77cGqtc1OMkQ3sQhle9tCFv/myZiuG32w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bpQE+kp7;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A98B6606A33A
	for <linux-kselftest@vger.kernel.org>; Fri, 18 Dec 2026 01:15:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A98B6606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bpQE+kp7
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-386bd881d39so2782736eec.1
        for <linux-kselftest@vger.kernel.org>; Thu, 17 Dec 2026 17:15:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797556552; x=1798161352; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=71eGnCJzi2QGzqYbuwmUrejwsbhBgKjVcEJ4N7xIUDI=;
        b=bpQE+kp7IfvHaSzevaRZqDrbzUYbeRQNS34Rg/9krndRYKu4geqkPqrIa44sef62Ig
         RX7Eu55Vm4DR8VOVZcYCVDTfdZkuAxfLYD3bVArkVtrlDLkfAETZ2gYUMw3iEB03dBS1
         475VKmbHreljWBDuKbpC+6TUVLXMeFMkQo7RYjPPIiQYqAaiJcALNXyjdNVF1IqxC9g/
         IBeWx5PqLI7jBbNS/pFR5GLFppVqBA80kb6dA9MZSOtLMX78rr0zsJFvX3DlQiYQdtwV
         yyhks8Hf9WSKvrg5ENP7QAjolH/6XKcN2v3BZVdHi6/iGmdi1jg8TCUG6NTuOtYI0hS0
         6/vw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797556552; x=1798161352;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=71eGnCJzi2QGzqYbuwmUrejwsbhBgKjVcEJ4N7xIUDI=;
        b=FvPl3PGNleeupaUFIcQUi2cn0Mzq0ypyoLubEJ+DKH48RFeiFbR4ehlr2V6LKNgbfw
         4gLfxgBzp4JH481lJ5p78N5REwryDlwWcWZ7+xa1GwMdKALevaOLX8A1/i6s/QIN1mtA
         AdQyRQTWtoFQRfg0Bwt9L3v2AsA/6iQ6BC73hVwrmUUfck8i4tXNc/4Opi8fTyE9NPgZ
         vgsvUp34Cbpn6OLsi0XxGNHB0aprWpnAb9xZroUhLuFIbkQnXkbtjU10iXdTJNjpWpgT
         SLStP3JNsUVtcbB8BU3EhLW63+HP/rmxMBbjjODmbLt0eNOxKRs5spb0eYvm/Etx3Ooq
         SbZw==
X-Forwarded-Encrypted: i=1; AL+hErH25TOWPlQtY4jooSZ9yKlJh3x4qaLYgObkj3crXq52LaNB1h3RO17Kx5VDllT12XKxJqU7tTy8AQ/pxq7G5aU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFbo8fB53IraAr2c6ceYvHWw5fJ9oK3uCAEmiIgfqFUB2G/yRCS
	tK1mPrKW58+RJBmCe/8nfaKktpPpv1ZiKW4zEPKSxyRnO/nXn9Oj/yUx
X-Gm-Gg: AZFdTZeX6nQ9+h01NorG0NyzsChmNtAEXv1LQBg0YXJFGJR6h3AJQ/S3Rle9qeus5YH
	M7+j1ouLEudB82+1wVZrnuhUhBSJwuEGvKq7V3wzmroPTF4oo3AZ2BgsQx9Qsp8ln93Z43EaqQT
	Fs00PIPxN/XFQ+8ZB0WhbvjfrU4AwIMCD6aZJe4dddFAuzNd1oKGta+1oPs7ulp4zVL/rKsS8JM
	xuxdkNfD5oizAZ+Fto/wi2Qa3smHhA8vJ0jBsQdD1vTB+a681AX++LCdnQbl0Otc5s+Z4IKXGtc
	00yUdE85+Q9n/ULlCiX85A/dPALWr+xQolawgsYkpYodGAe+g6w97B3ocFH5JiX92fvUHfzdC1a
	X3HAaraUYJrw7+sQFB8BaxGFSbf/hBMYJ2rePrjjQfFciDVH271MuydAbCVK0FXaENbqqbEoq0S
	gsauRYRRUAaelxLctfMIR7r6JpnnK+u4WTjnlg7co6zfPxr4oCISo1YrCP6qNsHInGHa6L83tGf
	sn796Vf1tDVmuW7Fz/8QLo5IM6B/1Y/un0X/Wb0tudhSeL8gnVqXYEvKIyH5iNHm2e1PsfhjCK7
	Vju0VyEgj7eicT7+s004VJLxHClY/dTL2wNITyrpgrR00+AlxtmjcETekSUSRM7hFZjIY6SYgnU
	lQw3xdd5hKv9ulh8NJGf098ZLwlnvCquP8VSk35P0rxH7MFDuPxmmWUj3DCA/yiM1tfhsJJVQ8v
	fz98ONfFs=
X-Received: by 2002:a05:7300:a583:b0:386:b3e6:e741 with SMTP id 5a478bee46e88-38a72635569mr4295229eec.26.1797556551696;
        Thu, 17 Dec 2026 17:15:51 -0800 (PST)
Received: from nugod-NUC15CRHU5.tail9f095a.ts.net ([218.237.104.87])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a60b81sm25979987eec.22.2026.12.17.17.15.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 17:15:51 -0800 (PST)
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
Subject: [PATCH 2/2] selftests: ALSA: pcmtest: Test HW_REFINE on a mapped buffer
Date: Fri, 18 Dec 2026 10:15:15 +0900
Message-ID: <20261218011515.3088155-3-sammiee5311@gmail.com>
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

Commit ad28d2f607d1 ("ALSA: pcm: Serialize and check HW_REFINE ioctls")
made HW_REFINE fail with -EBADFD while the buffer is mapped. PulseAudio
queries the formats after it sets up an mmap stream, so it failed to
create its sinks and sources. Commit f14f5be3c9e1 ("ALSA: pcm: Allow
HW_REFINE queries with mapped buffers") fixed it.

Add a test that sets up a playback stream with mmap access and then
queries the parameters. Reverting the fix makes it fail with -EBADFD.
The test skips when the driver doesn't support mmap.

Signed-off-by: HyeongJun An <sammiee5311@gmail.com>
---
 .../selftests/alsa/test-pcmtest-driver.c      | 25 +++++++++++++++++++
 1 file changed, 25 insertions(+)

diff --git a/tools/testing/selftests/alsa/test-pcmtest-driver.c b/tools/testing/selftests/alsa/test-pcmtest-driver.c
index 3bd6f75ac6f62..fd0a1c3eb3603 100644
--- a/tools/testing/selftests/alsa/test-pcmtest-driver.c
+++ b/tools/testing/selftests/alsa/test-pcmtest-driver.c
@@ -501,4 +501,29 @@ TEST_F(pcmtest, trigger_err) {
 	snd_pcm_close(handle);
 }
 
+/*
+ * Here we query the parameters of a stream whose buffer is mapped, as PulseAudio does after it
+ * sets up an mmap stream. The query doesn't change the buffer, so it must not fail.
+ */
+TEST_F(pcmtest, mmap_hw_refine) {
+	snd_pcm_t *handle;
+	char pcm_name[32];
+
+	snd_pcm_hw_params_alloca(&self->hwparams);
+	sprintf(pcm_name, "hw:%d,0,0", self->card);
+	ASSERT_EQ(snd_pcm_open(&handle, pcm_name, SND_PCM_STREAM_PLAYBACK, 0), 0);
+	ASSERT_EQ(snd_pcm_hw_params_any(handle, self->hwparams), 0);
+	if (snd_pcm_hw_params_test_access(handle, self->hwparams,
+					  SND_PCM_ACCESS_MMAP_INTERLEAVED)) {
+		snd_pcm_close(handle);
+		SKIP(return, "The driver doesn't support mmap");
+	}
+	ASSERT_EQ(snd_pcm_set_params(handle, self->params.format, SND_PCM_ACCESS_MMAP_INTERLEAVED,
+				     self->params.channels, self->params.rate, 0, 500000), 0);
+	ASSERT_EQ(snd_pcm_state(handle), SND_PCM_STATE_PREPARED);
+
+	ASSERT_EQ(snd_pcm_hw_params_any(handle, self->hwparams), 0);
+	snd_pcm_close(handle);
+}
+
 TEST_HARNESS_MAIN
-- 
2.43.0

