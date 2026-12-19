Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797697411;
	b=ZMw8UWWNZpMBlE3P4Lr0h2Ne4iP5+bDr5ZNEYhT2Iamx0Sogh7fYW4JS7oQP4ZJFJRud
	 J+T4ZjfyXNobM+se2pM6KRoLqrlWBfkMCuIQnIFWD4Xv3STlxj/Ork/x5cY2ab6x7Jd5F
	 IY6IZtTcRjXuW9hwAgfYLQcqrUHgu43DHnnFCPmD+7SWoiUsWJJKMe76Q94JdbLfTahMl
	 o8NMfQtsEunW0ukJQSrIAua/G2KyfmS0Ytu4BH/BM47tzdxtU3o+NAWwv0Txh5nyBaQ8Z
	 3jJ4z1y60Pwa8f3NqpHwiKHsE15sVA1awGyxBS/ltR7ISJq+Te6H6Ce8Dh3imU1BYAQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797697411;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=HOxpAbpwP5NBNrJC0Pz7jwrbCOG6P8XmGGa63TKYsO0=;
	b=UBLAbxjDEqkoTObB9kvaNfg6rCiNDrowcgBhLcMhNXpHtD80FP8UgAHiM61MakshH8NP
	 rdy94oRsvRnX0oocXCU+GrxE/qZm8jSlcuIDrzFEKExKrwayfDEtXgzBw4T3EFmpni6jx
	 Z9WQMKy9ZlgYg4aUB34AVD97wowq2unU0UexLmveqkTSCuHPYrRRh1Fz48fdx9XJDU0WJ
	 VBuheNNFgcqYm6CYCgsQ+jiMt4+wmHaoN3+dkoQo0nMqWsScPw2ks5/Zn+lRhx+KxTVYT
	 0rT6dwWib1ScFWESKBRwa4/p8H+Mlw1z8jBD17m9lKk9tZJ5DAwpHxgr05NpcL0W1YA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hANyUBZm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.176
Received: from mail-oi1-f176.google.com (mail-oi1-f176.google.com [209.85.167.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8EEE606A332
	for <linux-kselftest@vger.kernel.org>; Sat, 19 Dec 2026 16:23:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8EEE606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hANyUBZm
Received: by mail-oi1-f176.google.com with SMTP id 5614622812f47-4a451915d8aso1586947b6e.2
        for <linux-kselftest@vger.kernel.org>; Sat, 19 Dec 2026 08:23:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797697410; cv=none;
        d=google.com; s=arc-20260327;
        b=LH1oix3cppOYLMURF8YHzMSPGQ14k8yPvLLExZTA3zwZwh3IXreTeznoCouw8+DTbp
         v+1nTwX+geDb74DxpKmX5xXPvfDLoIo8x5ZBkdOlSCIidJ4tZr+xOJSaGRtxrXCMjzng
         Yo2zZCKWkt13gzz/NHRNohMF2GJjg6EBKOZPdhPM+l7dLyO4/Zi4VErd0gkJDI7tYPW1
         Xhm865sgT/Hrh+7b6cuqmYXd8uMtBhiFdNCf/+v/1AUaPozX0Z3ymY8lVwKxWVlvjhl7
         wja8k03bCGDrEq8bVHivActcYOhio58rCs8Iu1N8bi9ZeVbKmsPNYhXQ5woAJ4si5ebV
         IR1A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=HOxpAbpwP5NBNrJC0Pz7jwrbCOG6P8XmGGa63TKYsO0=;
        fh=Vp8bODmsQeXip6no6vhqnx4W6FOqeq+l2d+Yt5cUt8M=;
        b=UxdA2nktuAaQj0zXry2qgHt1+X2KJVi+86Tfm8AKq19n67fl+HVvpOMAr8yPHnGUww
         L7a7cipeOHjJpmxST1mzrnbDZpucImZlpDcu08yvwTC7pG/diWyWVQk5u9Q4LqUxdZMv
         4RFw7Ze09qAT4vE9EAogqfauTDdh5ozrk40e9bgbUP19CeKNvDPUQfjYJZkHZbgpawAH
         2u4ihKV8bxu0m+EqjtIm1F3PqEKissczQu1pJc7EFvVoGBLPwxgLFRetSyv5WBlDnkT3
         MJxBkgiAxPBsuRiA1ISuwpkt3VuKU6trxw7Rsujr2GORzL26Xwu7lhECIdoohcBD/ZaE
         UtBQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797697410; x=1798302210; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HOxpAbpwP5NBNrJC0Pz7jwrbCOG6P8XmGGa63TKYsO0=;
        b=hANyUBZmBxG1zl0XGFMnilWGgobfzWJWM0bYq5VtS6d8J+4GASZISLBIm5Fhd3/ivB
         gSJHcvulaeF46YNilAkqC8CjDph8sC/W7Zu9h/xZ9EPJeZVyV0ZFHi0IBYQB/KhJGrw0
         +d8sr/+GW4fKwHYCpljVB+IjX54gegYN3A/u0I8T5G8JwNJ8TKxRAZ382L54+zDYILO7
         ti4xg3fuChorfPaKwKNEiJCv30HVsszeW9ARyJgfKQOIs+mDKjOXdJUXtqNIpBI/kKDu
         eLhdX2eKnTJtJ0ilg6g01LtSuwO01deG5/rBKEv46HKPGx9fmS6BQ+o1K5PR3oV2uzwP
         51vw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797697410; x=1798302210;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HOxpAbpwP5NBNrJC0Pz7jwrbCOG6P8XmGGa63TKYsO0=;
        b=gllD6aGeeI1aYSjVleAzXKAnced5S1Gx3T7on7JOE4U80VotaPLimjfdXMwBkOcksG
         KyqAN2QmGSsLECdpIWBMeUa1VkIalQc/9C6gsFDUjw7mxYNUSBkdiJc27VAwk2TTo7xG
         cFJH3YdZgH382cwmmAfm2TFqeNl7n1SMnj/uYwUIywR2JasylYcwvuOlZX6o4WmfmjSu
         xNEownH9uTzvu5lHieIpZBKjsrANdGn5cHdtORJiZIvJYb8/jGgWxxZMC/N6O0hvNj60
         yLFPMgveqe2gWZnMtoG/m0dl6aUaBffcpOREJWlgkoQMJ9iWlvpBYslP3jwazqHDfcJx
         0/yA==
X-Forwarded-Encrypted: i=1; AL+hErHlBFxJr4bfEHkmi1wAJVUSWWrB4TK/+s2//KdLNY2sGEtf0Mt+p/oSwpKJ4UVEqIXrek36CvUb7Bzgp1Lo1fE=@vger.kernel.org
X-Gm-Message-State: AB4q+uG+k59//Sm8q+HvFoxEiqs76yfbYB1tZa2x8Znd204gnWgb0395
	KFSMGEAST8MN1TEcWk9aNTqEX5qfrM7zDoYoVc16BY/Vm0WNl/7oBN6tS4E3nnYjbTgS/bL2yRo
	pKzSjNPlV8pRVOsTh3YrX780zMDfBrKY=
X-Gm-Gg: AZFdTZeD+mnvjFUGVjMPtj5V4yCjNy46MYn2Qlp7tSJUsCg7kRDcFR4OixCUEsO/oCO
	mOER3abDi0kSmsilEr50FxIlLimO+Lp6kOAoua+6fpAdkI8682iqU3r/pPP6c3H/bHn0etkXo2Q
	djFelxybLQSgeZ8KcsSAW7XWhePJ5WPtzKtE4RD0kVJZljBgyqaGoNySKZtv3UraiDz2TVzsYgy
	M4ARjne7wCsfpB+jXYePV2V4OEmqtnBirQqB5diABERoxdRjg4tZvqxdBCsdiribq/B24qDRPis
	p21bDCRdB1y0jKpsRg3BFyW9ZEck8yU1HSjMXT5W00/t4h7ps2J8Q6bBK8PtK3S2vGFgXRAEQcF
	mlZpgcRa3Jv2Px4ap4On0mWF156Z7UdN3CxAWLhl8ygwMOkSugOPk9PvuoMMOR2odZBo8EF69fB
	um2mkY4jF/1kOoXnEcAnhssUJLNBKGfP3YhYaNRtLt2LluzKkEm4yHE0OeIBVTmxs1zZ+M/AD53
	6pA2las9Mq8/0k7dMPLxXUPBoAZZMj+0FS7/PxI1Oq9pEw=
X-Received: by 2002:a05:6808:238a:b0:574:54c:4dfb with SMTP id
 5614622812f47-5854195b2bamr1828909b6e.15.1797697409810; Sat, 19 Dec 2026
 08:23:29 -0800 (PST)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261213140524.2c30e5e4cc5ee07f@gmail.com> <20261213140538.d235cdb9ec748da8@gmail.com>
 <ax6yivwZA0cTIWIc@fedora-laptop>
In-Reply-To: <ax6yivwZA0cTIWIc@fedora-laptop>
From: Ming Lei <tom.leiming@gmail.com>
Date: Sat, 19 Dec 2026 17:23:17 +0100
X-Gm-Features: Aa3M54puMT-F0m9uJghF1-V8YlEuGn3vPvRtk_EX586k7vQ0Y5a_T6UiqcDtOSI
Message-ID: <CACVXFVNjK8xeDHQtm-Eo4LpP2ZUpf7z1oRjkfkx-c+VtAnuz0g@mail.gmail.com>
Subject: Re: [PATCH v2 1/2] ublk: clear UBLK_F_NEED_GET_DATA for shmem zero copy
To: Peter Graham <petegeeg@gmail.com>
Cc: Jens Axboe <axboe@kernel.dk>, Jonathan Corbet <corbet@lwn.net>, Shuah Khan <shuah@kernel.org>, 
	Randy Dunlap <rdunlap@infradead.org>, linux-block@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 13, 2026 at 3:58=E2=80=AFPM Ming Lei <tom.leiming@gmail.com> wr=
ote:
>
> On Sun, Dec 13, 2026 at 09:05:38AM -0500, Peter Graham wrote:
> > With UBLK_F_SHMEM_ZC and UBLK_F_NEED_GET_DATA both set, a write whose
> > pages match a registered shmem buffer still returns
> > UBLK_IO_RES_NEED_GET_DATA. ublk_get_data() then overwrites the encoded
> > buffer index and offset in iod->addr with the server's buffer address,
> > while UBLK_IO_F_SHMEM_ZC stays set and ublk_start_io() skips the copy.
> > The server decodes a bogus buffer index: kublk fails the write with
> > -EINVAL when the index is invalid, or if the bogus index hits a
> > registered buffer, the server silently writes wrong data from that
> > buffer.
> >
> > Clear UBLK_F_NEED_GET_DATA when UBLK_F_SHMEM_ZC is set in
> > ublk_ctrl_add_dev(), matching the other zero copy modes. Fallback
> > writes then copy into the buffer passed by UBLK_U_IO_FETCH_REQ or
> > UBLK_U_IO_COMMIT_AND_FETCH_REQ. Document this in
> > Documentation/block/ublk.rst.
> >
> > Fixes: 08677040a911 ("ublk: enable UBLK_F_SHMEM_ZC feature flag")
> > Cc: stable@vger.kernel.org
> > Suggested-by: Ming Lei <tom.leiming@gmail.com>
> > Assisted-by: Gemini:gemini-4-neon
> > Signed-off-by: Peter Graham <petegeeg@gmail.com>
> > ---
> > v2: per Ming's review, clear UBLK_F_NEED_GET_DATA in ublk_ctrl_add_dev(=
)
> > instead of skipping it in ublk_dispatch_req(), note silent wrong-data
> > corruption when a bogus index hits a registered buffer, and document in
> > Documentation/block/ublk.rst.
>
> Reviewed-by: Ming Lei <tom.leiming@gmail.com>

Hi Jens,

Any chance to merge these two patches?


Thanks,
Ming Lei
