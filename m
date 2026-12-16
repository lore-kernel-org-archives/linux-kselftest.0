Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797392553;
	b=YpLXMqUvHO86Ju9q73Uj/oxUZWygB1GHV6i6qyvtgmEfCm9n7H+bo0v5MBTP3aIqrUdW
	 78Nub5xpQpuUlZ5XfH/zKyP1hFFMixcN/YdDV6ObyJuwcjnfbk2bgjn/Ri8mBJe2WR+WD
	 du3aVqthvhIa0TMhX+Nq1FkSFPxL+UAS5JlkRf5MVKUYkMCWxYKrr11sRRxUVqkjH5tiv
	 Lb6ZjmOZs/n+UrFbpPTbF3tg61Hi3o09qzXC0zV2LYWpNN8aaQNxMAUkbEcxrGp+IuCxA
	 ivpzsVJLD5VKed6BNtEC45oyoscJl8+hFrX4zLBHM+S3tHBHGI3d87cTfVGf7BLUmjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797392553;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=FnZV79w+npzVFrxSb6ZiEGxALYg8I+P6YUdxcj4LDf4=;
	b=yyVvFwRpyvGiNIacsJ74oklpHtA9rNWxzyMoZCeywOKwAyLLjcGtz8P2jhqdFdk37P1x
	 72b+NSa6Rd/91wLv+io7LgLslRgqZe/anTUjmSaOgSu+nb2gJjKTjo9kLvRPLxK72atM/
	 KMwFsCNJlc44WH1J8+yxwhcwUsIqCjqF/trS/mjH2ub1LokHigDBXirBLF06eiqF7XFRo
	 Li+ESCEdwaM/kC12LF7d3IvNOQx+vkLEEm/nWs53OFW3yAWrO/sru4XyoN/B2ChfMV1mT
	 kcTpLtqiZveA8wnW1ok+pvsFEHy4+QyXKzwxJJ9vgZbi2LRG52uUyTiWQmRsfIj49+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=OWN7gcTJ;
	arc=none smtp.remote-ip=209.85.160.197
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E59BB606A31D
	for <linux-kselftest@vger.kernel.org>; Wed, 16 Dec 2026 03:42:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E59BB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=OWN7gcTJ
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55effa881b1so21043771cf.0
        for <linux-kselftest@vger.kernel.org>; Tue, 15 Dec 2026 19:42:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797392552; x=1797997352; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=FnZV79w+npzVFrxSb6ZiEGxALYg8I+P6YUdxcj4LDf4=;
        b=OWN7gcTJ9iITJ61LB1jB+bNiGz1H4fXaD+5FM1Kny6/esLzbbOhlxHlqlyteTeh+Dc
         2O5tgmzUYuRjYwA+4sG6TxTCZuBAbIe1CYgs2aBtGbOmvIwA8miH6e9zHcYJe6geqrnz
         DM5U/EuafLKaBqsjPlWuvla+Yo4XB+73roM9/hoQ+5ljflLy12hRIYCxQkAug1Ks+gvH
         sMV6UnyMYiPwPeLP0BZXA0kOLUt21S/BEjUvAjLZqbWYexAaSAjZmRU1wn+IQzjDf+UE
         jkVKXfznZmkGZUbu+QKqMACTKQF6Z3Z/vIBmMhKYG/pI/R9EsFNBiJIZRxD7N6SunhFD
         oyaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797392552; x=1797997352;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FnZV79w+npzVFrxSb6ZiEGxALYg8I+P6YUdxcj4LDf4=;
        b=lnyb7rnyZUey48K6kk6St1+DUEqKv4jcDf82jAJ7JvG/rZ7+YYqMLSpr5OstwdODH3
         RSlC/htXCkKXotdYvHJsgZWjmo+8Su+Cv64u28aC7Gopf/k73OA5WD/h5SL85fDp589G
         aSztI/0rclRUQlbhlMpRFgH5YbJu8BbBJ8lAIUAHiM6S10xEGdWznJCLoaJBfR9aMv99
         z189nwaTihvReY6ITdjIHQn2IjaE19hNeUGe3K2e5oxmu/sV8zp2VlbYfpnffVXcpMhn
         /syDYjUv0K1UzfrAguNKV9vqqLKGx/eA450siokD806cVH3KbTZoz0x/IwWAfgbO+u++
         7XZg==
X-Forwarded-Encrypted: i=1; AL+hErHukFatVxQBp/oAQmsqu8He13mdMrKOW99uXijNbh2tEtCICLCA2ht6mmH0b9u/fAvIsTJ3J4+dEtBRWpSmb2g=@vger.kernel.org
X-Gm-Message-State: AB4q+uG5M1TeGE4nr4aNcxxEvLCy72C+kmWOtfetW6GVB1X9EjkWBn9I
	MOfHcI9a0Nk8b+garMLWK0rHxzooN5ftyl895XSnecZUpZRkaivNMWjSehS86TO3zjSBQsAZtpO
	rCCmcbBlsCg==
X-Received: from qtww14-n1.prod.google.com ([2002:a05:622a:684e:10b0:55e:b0d2:26f0])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:622a:8595:b0:533:2feb:9fe0
 with SMTP id d75a77b69052e-5603dd14ee1mr23894091cf.31.1797392551612; Tue, 15
 Dec 2026 19:42:31 -0800 (PST)
Date: Tue, 15 Dec 2026 22:42:30 -0500
In-Reply-To: <20261214145758.46713-1-muralikrishna2444b@gmail.com>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261210114029.32352-1-muralikrishna2444b@gmail.com>
 <179725916162.3136.2291633406072185535@kernel.org> <20261214145758.46713-1-muralikrishna2444b@gmail.com>
Message-ID: <willemb.3679170a7194d@google.com>
Subject: Re: [PATCH net-next v6] selftests: net: add tests for the QRTR socket family
From: Willem de Bruijn <willemb@google.com>
To: Murali Krishna <muralikrishna2444b@gmail.com>, netdev-bot+sashiko@kernel.org
Cc: Murali Krishna <muralikrishna2444b@gmail.com>, Manivannan Sadhasivam <mani@kernel.org>, 
	Shuah Khan <shuah@kernel.org>, Hangbin Liu <hangbin.liu@linux.dev>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, netdev@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

Murali Krishna wrote:
> On Mon, Dec 14, 2026 at 02:39:21PM +0000, netdev-bot+sashiko@kernel.org w=
rote:
> > - [Medium] Running the new qrtr_endpoint selftest on a board with an IP=
A
> >   modem resets IPA's record of the modem's QMI state, and the patch put=
s=E2=80=A6
>=20
> This depends on the ipa_qmi.c fix [1]; please apply it after that.
>=20
> [1] https://lore.kernel.org/r/20261209095540.13069-1-muralikrishna2444b@g=
mail.com

> Applying this net-next patch after PW #1236797 does not resolve the IPA
> QMI reset hazard: that series targets net (not net-next), is unreviewed,
> and still has unanswered Sashiko Medium bugs (dropped early modem BYE and
> an unlocked modem_sq race) needing a respin. Please fix and land
> ipa_qmi.c first and repost v7.

pw-bot: cr
