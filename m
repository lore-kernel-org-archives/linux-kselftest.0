Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797136677;
	b=ySy5qmEeoBKBHYA89zzxm1t3ARN7Co5AjQ5J4EZVVpybZB6Ifq4ei4EqwelPntJCdQSB
	 3WcQgome3hcVFuqE6jgpb8LcqfZ97xVKt4FcNOkmEHhk0Y7rVjjMgGlwtmp05mIMzbvBF
	 fX4ITk4Wm242K1wkkMZ71G8UIM4drfXriCoNlXryLEffRmrM1/OvgT6KhRw973vUUN3ru
	 3RpkW0s4uZyFhZrYCG6e8/j/cPTb1lgf/45Exqx8zXCpsF58NohHkPj2N8KvnhVOFWcAE
	 KB2jiPM34s+PXLFbYLbwjNBF2wEcemdmxgIfJIFKwogkLZKNVBjUdT/2s3tsmkDHzIg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797136677;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=50p/vqVAb/bLx/yS50dt2Mi1qLsfeTqM9OSntN1dZ8M=;
	b=jw38Za8ZKP+8asi72qWHww8FjLHlvxudaTGQCVKhYr+PuHp+zyzjAcM6hyoEmj0CKvvz
	 vVEk32VGqftkh2U4rNFFu7tTU86j3/HNNxGMdyNe0vcIweF9srTzEMOCJvcDl/gAggA4g
	 QhAa6NsFEaw8vkcUYy4CrA0aDjew8DX2Q+2fH7lQXESD69dMvhlOZP2y6uemyK17fJx+V
	 YF/L4lJEYYR30NY096w9tqVXOR3M+IncKnfOcFIjtbCHAzmInZGTPAr4cQ9BP84OBUgjn
	 Tw1bfkNYZ7NTDMu8CXXO9qXKihQ5zHWLTJhzIDHeDBle6k05JxqG0rdfjXy2bEWkbbg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ROKLMp8b;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.181
Received: from mail-yw1-f181.google.com (mail-yw1-f181.google.com [209.85.128.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAFDF606A31D
	for <linux-kselftest@vger.kernel.org>; Sun, 13 Dec 2026 04:37:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AAFDF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ROKLMp8b
Received: by mail-yw1-f181.google.com with SMTP id 00721157ae682-8b4d07494b0so19774867b3.0
        for <linux-kselftest@vger.kernel.org>; Sat, 12 Dec 2026 20:37:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797136676; cv=none;
        d=google.com; s=arc-20260327;
        b=kcSwt/T7UF5FDHHNZUDg/8iiKQeZERijZZ1U4p7CfB5ZWXD+b6SdK9kKpAxKyaTYJt
         5Wl7pwuy/Un9cH4umKj1n5lO1UzJTbJ+YUyjzIBVLFcTvKH9JkE5AwiGqNAObXBoqING
         3+gUf7nSD2YkiS4/3/X9O9l86SnGDmx/veaUyZMyIQEXF89aYoLaqoWAwX5aziIBcHDS
         OmIapjglcv6IKCbZXHf8pISfhyEtBKukKLNPskMHkyzSDEW6N5f3+pz28Ib4s470i/at
         KM6Nh2lVc0w3vcCmlxyVDRi2a4VgdsIAkOb9TtFUjJ2TsnnqkZ1SmJb1INpTIe6fda+L
         2cUA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=50p/vqVAb/bLx/yS50dt2Mi1qLsfeTqM9OSntN1dZ8M=;
        fh=NWn1/RDI1v2vFgarofwL4Tsvhnrb095+es3HOoLpfcE=;
        b=S0W4XnsjiOUdGu6xxTw9L9JbvjNpFYrfZ82ntHAsXo2vMjJZ5L/BvbM356Nru9aqYx
         HpG22m484aE6V80cp83hCP7XozgaiHdz8XWg+TSNcAx4T40SXO9yqK4Rvy8L9TwslHBK
         ETy8PbOT/fp0GwWgjZJiAf624BOX7zZkl168QGpQo+a58aDtALGP+NLTmWPrb+/14dzS
         ZDEz+2V2X04KUPGioEzPLlUwW03raL/sOv1UIdv0bP8Lcm4/d5nHJaGYxKhu6Fmzp5Oh
         C92Rz+7XvQspaeUTjvsdOtKiijGzO5GwYse/Ye9lCI9WKFeKXicrD+qZWpyZT5Js+K+9
         zMuQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797136676; x=1797741476; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=50p/vqVAb/bLx/yS50dt2Mi1qLsfeTqM9OSntN1dZ8M=;
        b=ROKLMp8bACCqdPgpY5w+kOENrAmR9Wk4TLSREkYBCS4e8Tlh0QtGuIJOVH+SJ/IBKf
         QygytoZBCQBMT1bWHx3iodeJyQwQDSTABOiM2UhcM7NUeXzwa9BLOdUJegW6fjYKBGgC
         91qlP7PqgOKCFLTtpQq20/S2YXbg1UdAjDI/D+Te3dV1nMskJD7aKbanh89qmfrjS5BA
         vcAzDrElCPe+VJPEdQhgdgOHnCcaEOB14M9I9vvKIrGbwC0wRlnlTwIA3LxaDjwKXTQF
         ARJG/nsxjzIkxI50EIUldetY0s0jYkhA2sc5qv9q0g+q0rpcztGfh4jPnpRMiUZQkkWO
         OHLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797136676; x=1797741476;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=50p/vqVAb/bLx/yS50dt2Mi1qLsfeTqM9OSntN1dZ8M=;
        b=UclOw9tBK5yDt/FqxTDWKxII/jtUvXPvbcgxPSL/zFh1JYDlVXaGHa1ynQYydMqMlZ
         omV44pvpFwPe6z1ej0V3yVdY83i4OwpWaO96AY0vjywdZT58S7XYy0hoMcFTwnNin2Lh
         PUa/PzwnXoS5ZdzJj4GUMvy3ffGW8HWhYLmbOrbWK2aQ1BNuaZWuwfmOswMgsHRkAURd
         K+0rl7Z4cVIoktbAh+6SZ8fG6YhMTCMn3W6TqszJeoQDYKp7vldBOZGIQ3wOqTLqhywe
         GN2Q6VvK6u4aBqbmAvfcbqd/PrTWtYELlipuFLh0Es23HjiQUfIhMqtC3w0fwI7vbJ6e
         d1bQ==
X-Forwarded-Encrypted: i=1; AL+hErGGU7CGXrLQML3WHYwLy5st6ehomzMUjTV2pytcQTOSbRP9o54/vw/V8XEkcL6n22M2lTTMme3jGMzNowpBS8w=@vger.kernel.org
X-Gm-Message-State: AB4q+uFRnLiU51FqXcrakOkmzEwcTGzvT3LurZMAI7NdJc0vqiqhMZlV
	/yYmWfI5hUu3FM9aQ+18A7BiXJp9iIJAFx9igtEzw0/pAuLINK4HbAgmVZ5vmhAPUK1LQ/NxoSj
	fZJj5qz28CjmDs7YSodsXcPGUQbPkukk=
X-Gm-Gg: AZFdTZdOe/IPnDonJdNlu9yBY5ahqtDwMh9YaUmI2tb+Lsbzci3jk0mrYaxAow0d7o8
	SyAKVSYaI2LLMHQVfJ76ypv/rnvnpH9dGwDQNXjOMErsDfFWrLCDN6dT0uQeny3UCkHL+RvQXjN
	S47CKQHvJ7r5Xblhnrc2XmfjkZ3hBMdcHk+w4HWL49FxTYlB1BY5ShvaFzcoGUX36R+CSe5rkSi
	GO41/E1YMdgnQi7g95J366n+NZTexyqYhhlrF/tjv5cAWzVsRlYjSSSxSkI4CwMQDIAzs0puBtZ
	c5eRTq1qtuit1xIFvEQEfl5FmuYHOtrogIaOTVMLA1sqovveLB7yLfKBWTkMRZTiQVBjti2qUQg
	M9zJtG7W+rtu9f/CGPD2h4I/AJp6CYUUbNCrw3ygd8De+0h+O0LEbR4SCXgxS6Wr8ClNB0B2Jhu
	sXBkyXlbCqEVwQumGmYMWc/X6VJllRwwkX/spchjU0CMBBYjg=
X-Received: by 2002:a05:690c:6802:b0:8b5:72aa:4033 with SMTP id
 00721157ae682-8b76f35cb88mr15747207b3.16.1797136675735; Sat, 12 Dec 2026
 20:37:55 -0800 (PST)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261101194814.188536-1-asiyee994@gmail.com> <0e376ae141a7b8308af63f7c4e3bbdf3.ndokutovich@gmail.com>
 <CAK77STATw3XRBUDBf-yxQYd=Nvins2ue8HgNGDaXgW=rs+gA=Q@mail.gmail.com> <71f37a8fb35981353926e21fc25d09ce.ndokutovich@gmail.com>
In-Reply-To: <71f37a8fb35981353926e21fc25d09ce.ndokutovich@gmail.com>
From: =?UTF-8?B?TXVoYW1tZWQgU2FyxLF5xLFsZMSxeg==?= <asiyee994@gmail.com>
Date: Sun, 13 Dec 2026 07:37:42 +0300
X-Gm-Features: Aa3M54q2FURH7n-09RQ0r_dlAsaLGhU5HwMl2SCyN8k199Y1CM5xUN4zdUzf4EI
Message-ID: <CAK77STCDLLKG=01-a80EHgObmRX6865fbvX3aZzJ0sA42BLctA@mail.gmail.com>
Subject: Re: [PATCH] selftests/ipc: Use IPC_STAT to get queue information
To: ndokutovich@gmail.com
Cc: Shuah Khan <shuah@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, 
	linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Nikolai,

Thanks a lot for reproducing the issue and testing the patch. I
appreciate your help.

Best regards, Muhammed


<ndokutovich@gmail.com> adresine sahip kullan=C4=B1c=C4=B1 13 Ara 2026 Paz,
00:09 tarihinde =C5=9Funu yazd=C4=B1:
>
> Hi Muhammed,
>
> Yes, please go ahead - for the code as tested:
>
> Tested-by: Nikolai Dokutovich <ndokutovich@gmail.com>
>
> Andrew already queued the patch in mm-nonmm-unstable, so he can fold the
> tag in there unless v2 changes the code.
>
> For the record: tested on 4ec72f133408 (after v7.4-rc6) with the
> mm-nonmm-stable cleanup, CONFIG_CHECKPOINT_RESTORE=3Dy and 300 pre-create=
d
> queues. The baseline failed on the stale queue stats; with your patch the
> test exits rc=3D0 with no failures.
>
> Thanks,
> Nikolai Dokutovich
