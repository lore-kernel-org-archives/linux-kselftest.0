Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797166370;
	b=VVZQ9JZ5CNvIikp9EkJqUqJLzZnKNESf/0ZjNnWAtV+YmAn4DYx1mbs4i50a257alosR
	 ewD3XUROGjIPLQ1RENqknNZ/+ecVoV9Lb+LCBoSXBAOxtakZszXymSVDsweyiiUOO1BVv
	 mo4aQhX/46V3YF3tR2CskdNa91jf6l53qlKo2JYj6StmlP81cOMkUB9ILBvuCHmmLPdCq
	 w1WSr6BZUPnoA7I5ddsybg+nj7faGRan1/obNkfcKxrU+hTPDtv1+RWazNBsrN4AyTw6F
	 F0Y2Az5E0k7K43UoRoud8tGjXDfo98CFVEStVyo1HTQGI0sP+zI4ctFQx7WsDUtqVbw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797166370;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=tRcaHbmLHmqENz0GHCPX0ZGp0w+1BYW+bCkyflGaZuU=;
	b=mxMvm2NRr6EpS45nh106lbtor4P6DwaGwiJoxYl7OBDKaWNRM0X4IlOeTMygziFT/xL0
	 qfPX3FVrvPtJtal+kOURjySVVuWBPPTp2M9ZTv71klokRUZIQHn4P3aFl1IGMv5NL8t+W
	 Cdc0RhkkWPJPpZxOaO77pSwdnX25XQZ0ExRKAbl/R+YXkMYiwhRaNcFHK+H2itkpwrJgK
	 NCJKeIZ0qSePueO+RzQQ7O4aiHVjuxLBQ5mWtzk3YLbplp1ySBCBXkCR1/Ph9fmUSnu6T
	 XNzbyTOpVm9ptuvO1R7eE0Qrs5kWkkfJMzrjmnvQCxIoPJErsPEkjGTlc1pydwB2Ysw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f0JBVL4O;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.173
Received: from mail-yw1-f173.google.com (mail-yw1-f173.google.com [209.85.128.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E739606A327
	for <linux-kselftest@vger.kernel.org>; Sun, 13 Dec 2026 12:52:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E739606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f0JBVL4O
Received: by mail-yw1-f173.google.com with SMTP id 00721157ae682-8b5f67966adso20041587b3.3
        for <linux-kselftest@vger.kernel.org>; Sun, 13 Dec 2026 04:52:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797166369; cv=none;
        d=google.com; s=arc-20260327;
        b=IVPqui9uVt6WAs+cEm5+3Y+pDcpFlHog18fhRor1p9Ye57Q/VnFnoK3gz/QfMnQI8v
         7e0wH12CBLtPCmpZhh+BYWGzTGDNRX+sLoscH+lf70PYOkkYWhTjMzOwRDV1smuL5cKA
         ANgXEheCv8t2yG6dfQUUy2y8hyKyzuapGeUWCGtAQUDOeCT8nC+IfifEkNENvAdYqLvz
         twkPLByEnQBBWGnhhgGCSbLkvd5gbCyPq7EFkvDiQCuxW2NHikq7zipUsyHWElVIKtr7
         2kOZYEVAXHwUkv7oJE58AMnHbKqpCBfPZgf2wj+80ErRK5ORpjNGgTlSdRT2C9uJ7qUH
         VWyA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=tRcaHbmLHmqENz0GHCPX0ZGp0w+1BYW+bCkyflGaZuU=;
        fh=1DydLFhsIkxlMb1XlFWSXviA6AqQ0w9yQFBg1cp7EMA=;
        b=S7674PJLF/giHvXp7xckcY6WZH1jVc7lkG0AdBtwqjbpkMGhEZvbZA8OXlay5G5y2n
         fgJV0kCfpVx0y6waFC1NJaoFTdpHA6uualJpRQCVn9ACey3fHZlBCTrQc5Osm86K/1Yd
         WP0HjYfNslhmC3GsDzmo0mP2F26f7EKpxhk7RbwwoF25YEtrFDLKA0VoFVmi+1JjWB1G
         Lo2sqRGTVW+BlS4GQ+l00r3cZt9ILfxhSH/HVCockh42lx20Cg1ytx8k7FzDL9X+TzNe
         AtsKYXucNnMgFNmYjtKCaCypPdEcUoXqAXXxgvWmO1OvFT8KgT8G8PZph8FQzdC2oJRk
         8k8g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797166369; x=1797771169; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tRcaHbmLHmqENz0GHCPX0ZGp0w+1BYW+bCkyflGaZuU=;
        b=f0JBVL4OMxpwj+Y0SYcn8bdZpChfFkRcaYk3dGHcB48dusbYPKCZdx1F+ok7ZXuaQw
         ExJVrpNj8b7rttwl1PCtppekLcDBxOB8iIlS83iXq5rp1+HgNoGiWY7xGsrYLjgmQ/+G
         MYMLgjnFWzokQJf0LQh7v182kdlAjOrDA5DRB4QE2DPQhMblmDRPjalWf5mLXrFVrfxQ
         U3xN4aEK1mQe3+swRmCgm//RWSLI3oofihSoP1lef8XFdPxfKIMvXHvj0hSB1e6Yxoft
         5kQSmK594CNf7LB2nFZlykvhzfF6KQs/F99zfJifUO8KNxX6rFCHeUBHVSbypvVRyKvg
         o2pg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797166369; x=1797771169;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tRcaHbmLHmqENz0GHCPX0ZGp0w+1BYW+bCkyflGaZuU=;
        b=Uz2vfnT8jgg7zht0JaN4ybPLoCzs8sdQKvzwtLS9I/ummQJwY2l1PJcTI4px51IrSC
         Kz6dyaMUE/CweUeRJQiZNaTwWuQJEdfxbUR/f31LuqrfUy7C+5AipER7zse5XsXoFlYj
         k78t8TXdl19Sru+AWZuaZLT+lCcG4A9JhbbpNyqMg6jZN3j7w4vro2qESGXP63kG3+EZ
         v89eMeib1AvbIVripyZrGmEMlQi6Iu9HlR3P75iXptQZuGEQosd7WceBCq9Y6TPGlIrr
         rS5Y159S7r/+s5TibFrRS8BiDBGDest4MAwSN8ZpqujrqjuGNmqc8rEzqIPXSLgoglHV
         PD0Q==
X-Forwarded-Encrypted: i=1; AL+hErEznQRsmaUXd8pF67S7qUPIiuk8h0c4PEaXw3DYJlcV19FOAGIw2g2gT63aGPu/34lR1+wZGLV69YAj5+k6M5Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uEzhjI4v22CcmSETSCMNpAtBTHiI2LbCN31Cb9EV59xr8A3WAmw
	xVyU2J/lQ3krcB4p4d1pmhsdr8Tr3MMVrOEP31axfotOCjkg9SqhGKWu0KyoQVAbj/Dg6rDtdWz
	v/RqbPBp1l/qA10Aw/i4F/Wjex1NiVJs=
X-Gm-Gg: AZFdTZce8Yvpbpz6m7YNILVbO/jLBOFaSZe5+mfNdDEuRLlMp3QzW1DS1NUfLX/aidP
	TSC6Qg+biBq/yDMrL8iBZRfECcZiTpAulsfBznIAMza7oV2ZNau40TDzsmVosPb03bp3fkfxSir
	lTMu59ArIrWi0JuJQKAGZ/zt/fH6S82hIJLP6lu27PzF17H7L87wNjY2o4jU/3QwzdbpiRZYaCI
	xGF40/s5YPQCxbCQvgBIihy1DqbYe2U+PQaq5wdYQVMYVzJvyd8s/EnjSn0Zlp6DOroa550Lh/k
	je9pjpFe9x5Ywnmi+01gFD2cJmntrwULu7BMQh6y5oLyCjwl8jLC0NPEwf9Qjw6jx4S2//6CKJe
	C16DCqRTq/ZPKknV8Bgo5z2gwbgO+WodzCSts9lU=
X-Received: by 2002:a05:690c:6e83:b0:8b1:7346:f1a2 with SMTP id
 00721157ae682-8b7777fdce3mr13846567b3.28.1797166369171; Sun, 13 Dec 2026
 04:52:49 -0800 (PST)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261206182304.105150-1-prasanth.padarthi10@gmail.com>
 <20261206182304.105150-4-prasanth.padarthi10@gmail.com> <20261207-tweed-excretion-df315bcd8634@spud>
In-Reply-To: <20261207-tweed-excretion-df315bcd8634@spud>
From: Prasanth <prasanth.padarthi10@gmail.com>
Date: Sun, 13 Dec 2026 18:22:37 +0530
X-Gm-Features: Aa3M54qsDsivLKZ0R-xL-YVMVH7-0PZvOcxsbCxCLVIlRlIdGLMngsm90yZaQ6c
Message-ID: <CAMFFDGi3TQcu_hVQ14oGzUjPEU4JUwvaz25jfQLXvvHeT=_2zw@mail.gmail.com>
Subject: Re: [RFC PATCH v1 3/6] dt-bindings: remoteproc: Add ASPEED AST2600 SSP
To: Conor Dooley <conor@kernel.org>
Cc: linux-remoteproc@vger.kernel.org, Bjorn Andersson <andersson@kernel.org>, 
	Mathieu Poirier <mathieu.poirier@linaro.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Joel Stanley <joel@jms.id.au>, 
	Andrew Jeffery <andrew@codeconstruct.com.au>, Ryan Chen <ryan_chen@aspeedtech.com>, 
	Billy Tsai <billy_tsai@aspeedtech.com>, Shuah Khan <shuah@kernel.org>, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-aspeed@lists.ozlabs.org, 
	linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

You're right. The RFC driver doesn't use aspeed,scu to control the
SSP. I included it for the planned reset and DDR-window setup, which
is still gated on confirming when outstanding SSP DDR transactions
have completed or been canceled. I'll defer the required property
until the driver uses it for that sequence.

On Tue, Dec 8, 2026 at 12:27=E2=80=AFAM Conor Dooley <conor@kernel.org> wro=
te:
>
> On Sun, Dec 06, 2026 at 11:53:01PM +0530, Prasanth Kumar Padarthi wrote:
> > Describe the SCU and reserved DDR resources required by the AST2600
> > Secondary Service Processor. Keep the lab firmware layout and window
> > size policy out of the binding.
> >
> > Signed-off-by: Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
> > ---
> >  .../remoteproc/aspeed,ast2600-ssp.yaml        | 35 +++++++++++++++++++
> >  1 file changed, 35 insertions(+)
> >  create mode 100644 Documentation/devicetree/bindings/remoteproc/aspeed=
,ast2600-ssp.yaml
> >
> > diff --git a/Documentation/devicetree/bindings/remoteproc/aspeed,ast260=
0-ssp.yaml b/Documentation/devicetree/bindings/remoteproc/aspeed,ast2600-ss=
p.yaml
> > new file mode 100644
> > index 000000000000..abc9496f022e
> > --- /dev/null
> > +++ b/Documentation/devicetree/bindings/remoteproc/aspeed,ast2600-ssp.y=
aml
> > @@ -0,0 +1,35 @@
> > +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> > +%YAML 1.2
> > +---
> > +$id: http://devicetree.org/schemas/remoteproc/aspeed,ast2600-ssp.yaml#
> > +$schema: http://devicetree.org/meta-schemas/core.yaml#
> > +
> > +title: ASPEED AST2600 Secondary Service Processor
> > +
> > +maintainers:
> > +  - Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
> > +
> > +description:
> > +  The AST2600 Secondary Service Processor is a Cortex-M3 core. The
> > +  system control unit controls the core and configures its DDR window.
> > +
> > +properties:
> > +  compatible:
> > +    const: aspeed,ast2600-ssp
> > +
> > +  aspeed,scu:
> > +    $ref: /schemas/types.yaml#/definitions/phandle
> > +    description: Phandle to the AST2600 system control unit.
>
> This is listed as required, but has no user? Something is off there.
>
> > +
> > +  memory-region:
> > +    maxItems: 1
> > +    description:
> > +      Dedicated no-map DDR reservation for firmware and data. The DDR
> > +      base must be aligned to 1 MiB.
> > +
> > +required:
> > +  - compatible
> > +  - aspeed,scu
> > +  - memory-region
> > +
> > +additionalProperties: false
> > --
> > 2.47.3
> >
