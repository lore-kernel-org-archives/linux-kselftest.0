Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798484608;
	b=pwrTstV8Kn4Nhyy888MCCS86FKUu/CWRgwYv9G1Y/aS8qd5pSA8d+sHUCuYj79Sp79VW
	 S0WxID34PkjoBqlg+iJHnd8g8cR9o3fOOXCioQrpGinsDH57ncFLCImaKtdtcaS9rfuLS
	 lRuERTSxx+WVJJbJBnBAlZdF1pRMYfqaurSDu7jUcPnjpf9KUMj/RROvMncLHY6Fcmw2S
	 PkW67nBB+RnYKoZGS09rxJARb+pR9Bl0GRlpEDf83aLQqD7XWBQgLOCBvFzKatExVTooq
	 hZPWkPylBskGp25IrQlsVY7HIJH8xkHhKCFCkBIHGI5r8qs0dZE+bITf/c4rHpOfYzQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798484608;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=iARY1/aulZ1JIDMs66qn6QlLH+t3jl5Lu0PiblVBUj4=;
	b=nwuO+8aV7qcY6PEztlzzd/FVhi0IfhSS1E84xkdrKID0bi70qzptKTofnEq48XoaUZ6E
	 5TkTyKuYT8NYtwPHPaS5FphvDbe8cGDaVb6+jsdAvPyXJW4viu3xV7iCc/Vmfu2Wi1+Tp
	 /0UtC4LV6KtzuVa6hG2A3QA4UvxxUXC4vIpFaRTQIJ7NEYejJHhAnKVG3Ww1KHAmPrxXy
	 CA1iFpA2nEycu+k3CvC7x9dJdB8HMPW50QQ0bfk/LE+P6diI8KdaxJm901dJ63csow5oh
	 H90tVdqIgDY+ZKJTxz1fcboALge8wyEyL30nHnfS1yQe40PfIJph8FWWGJR/tL/W5qQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=mojatatu.com;
	spf=none smtp.mailfrom=mojatatu.com;
	dkim=pass header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=iQfGiIIj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.41
Received: from mail-ed1-f41.google.com (mail-ed1-f41.google.com [209.85.208.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29DA8606A687
	for <linux-kselftest@vger.kernel.org>; Mon, 28 Dec 2026 19:03:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29DA8606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=iQfGiIIj
Received: by mail-ed1-f41.google.com with SMTP id 4fb4d7f45d1cf-6b47c1a3c74so6984261a12.3
        for <linux-kselftest@vger.kernel.org>; Mon, 28 Dec 2026 11:03:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798484606; cv=none;
        d=google.com; s=arc-20260327;
        b=PQURI0eVmavgyF6xmw6olP3DS+udl/AwRzTK1IzNfjgaSxF2uxPurN84EmQeKsFsHg
         6Zo9iOd9Ghr1EtU0iLl8mHgnbwr6olOgJOw6yLM7XvRQOTGTZqmoarA1rzZiY+alLiJ+
         DufDkhwGROTSf19Ezx9QyMDVl5jBA1/GzVGMMHpYEhUiyiGkH01t7WyBslmN7BTn3CnU
         5LBvvYZXbRc42TfO6OoX/TwYjhYlY182Xp5iSA6tCXd8FZhz9Id28ksl4oaNYMqQrfto
         bowF93m7N18eisfRUOFPQIThZ8RwYDHjYJMZeRElGze934Se4+JBT13z+RYT/c3GDpmD
         YiyA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=iARY1/aulZ1JIDMs66qn6QlLH+t3jl5Lu0PiblVBUj4=;
        fh=y1/gtYU6ZqXcvvtcNffX+i0IIBtHlAIQY8cGQ+R/X1w=;
        b=rqcTQJJ22NsDXMZ1JkjHadpcx0RAmxdciDnj2IhH+IA2AFsxLs5RFSpgYQscLEDqVG
         7KTAnUORz0rlwYKUVjO84yIJ7V3Z4jNNM8i92Lv0CvilMFfFHl2WQ8LuzR2Zde40WGb7
         DBsnw3R1dG8JBc2vFyLxCPLpfn4T4/bHp3OWgRYCygc6UJS5rCrDnQD9pVrOKP+aLODx
         hFS0MwbRVZmSW1n1gWJv9Ik0O6N68C1Nj+uJeho1LvnHCokwsiM0zNUtGgFpHBqL01qy
         id1pR+eg+VWM+Ds32sWqxIFiWbizeCqE/kU9CdXpJCamfpVqfHrn4Yt4y8GwfVh+8pw8
         ez1g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mojatatu.com; s=google; t=1798484606; x=1799089406; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=iARY1/aulZ1JIDMs66qn6QlLH+t3jl5Lu0PiblVBUj4=;
        b=iQfGiIIj4o7MvkTRy/3TpFc8QSk39pMG88nTXx8VBQpymej5wE4Eci+PrD6zQh1ukZ
         a2d0BAtotXqrPnq+fylCyzr9diFInDQNIIT7vU7GKbojo4U+TpLXmQJc4NoEtW0VXg4M
         69fSavhNRyee2vjmpDqKe9WleO7GjBjdoH09Y=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798484606; x=1799089406;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iARY1/aulZ1JIDMs66qn6QlLH+t3jl5Lu0PiblVBUj4=;
        b=K3UpGnv5uai8Lj4a2g6XxldgBYlC2/UIcUdR6eMYfd8QXH4/3CQh7RnxsBTG8vAFJE
         zFFLO3DJqDvgAkQaICekE27XEMx1RD2Bp1H5apsb4DOlG9zRm0gH2E4xTNS3+/KzuNnP
         EBj5sP22snlMJXMBfTkRFrtTBdqkTJLN64FVU1VeybdaMERevecemuOKk0FNHKPcBVWe
         16e20VsElAS9Ik9bTHCbwGITTQFD1yuRmAcFK9fhqAU+cs7u/S0RkjHyqbd2ZB/X9n8J
         wcMfWSfUqUC+zefY7V7hCrKImV5CSDExrM4lnDgNSqKgULNMhbUO3pUxRsja+NwnlPNw
         kx0Q==
X-Forwarded-Encrypted: i=1; AL+hErFER91f+oYHoV95hxb/Q8R8fUjArZQ2IzZgRzTh6P7jIveDw9eFGds3Xxr5N7OWpbXs6LW5tD8TCg8eEqybroI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHRLEgqZa49PIfq+PF+u1fFB7a26QjmBFiHtqoqZqN8Tx5euIUQ
	6uuwkMOKpHfFw+HKFOi2zbO0LppPRx5ussTTIe2a2KsF1p4f/joHAOvI8Tsh69X0goHWojk5CT5
	WVstUaRTV5oCb9BFh68XPKYjSfvuHnjJzIzqqgtBo
X-Gm-Gg: AZFdTZc8hhDSCEY3X05gFHZF2qWXthHZazu2HTxuV03VKL7s/ld0PqlSO2M6qc5WeXg
	8inDd9yT6gmfPoVqFtPyQPdOQmmfB1euJeVvB0KHZUP5aZAPV1hTRt1d3gEkbdacf6EkdExfxD+
	CkgQJt1JJznJEgt7YwTx3uoBQJF3JnsJ6jb9tTeaplxHmS12sNucFHDQaWoewTy4NtBZ3aNOoVB
	pfq53drB/ZMmy5w24chZ1AmIHusVpyW5WqFfwQYzD33Y5Pj6cPRQ5yuKjewtDzZfShWLURHj17u
	ZFkIkGxJ/zpfqpbggvd8go8Qg32eXWv9BKoTDJ5Ml3WghO3Z6H1BtnsP8gxGf6+lXMVfIhcY8DN
	STEJVsf/NBOd0a+0fSXsNHQofFw8kRtuPRMOfjOeyCpCZrNTFlhhf+fiEEmrJC8tfv+6ZL2CN
X-Received: by 2002:a05:6402:274e:b0:6d3:898c:3e5e with SMTP id
 4fb4d7f45d1cf-6d3898c7c97mr11884850a12.44.1798484606131; Mon, 28 Dec 2026
 11:03:26 -0800 (PST)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <tencent_6C12AC5A69314DAF5A28897FDC1AEEC3AA0A@qq.com> <tencent_676E2DF7C1541956F9B48EA6B52C08C45109@qq.com>
In-Reply-To: <tencent_676E2DF7C1541956F9B48EA6B52C08C45109@qq.com>
From: Victor Nogueira <victor@mojatatu.com>
Date: Mon, 28 Dec 2026 16:03:13 -0300
X-Gm-Features: Aa3M54oDGthKswigzlriYHXyw3R0T6_pvLcTL8oz7dxfitunju_RD3LqMp3vkWY
Message-ID: <CA+NMeC9Z3c7qZb85iAAVg3pkZSb8-V1kz9j4q+VJM58eVRAZNQ@mail.gmail.com>
Subject: Re: [PATCH net v3 2/2] selftests: tc-testing: add qfq reentrant
 qlen_notify tests
To: Hao Chen <pikaball@foxmail.com>
Cc: Jamal Hadi Salim <jhs@mojatatu.com>, Jiri Pirko <jiri@resnulli.us>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, Shuah Khan <shuah@kernel.org>, 
	netdev@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Jeremy Jean <Jeremy.Jean@oss.cyber.gouv.fr>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 28, 2026 at 11:28=E2=80=AFAM Hao Chen <pikaball@foxmail.com> wr=
ote:
>
> Add tdc regression tests to qfq.json for synchronous qfq_qlen_notify()
> reentrancy during qfq_dequeue():
>
> - 7e31: drop-on-peek in qfq_peek_skb() with one remaining aggregate.
> - 7e32: drop-on-peek in qfq_peek_skb() with multiple remaining
>   aggregates.
> - 7e33: nested qfq where inner agg_dequeue()'s qdisc_peek_len() drops a
>   trailing oversized packet.
>
> Signed-off-by: Hao Chen <pikaball@foxmail.com>

Reviewed-by: Victor Nogueira <victor@mojatatu.com>
