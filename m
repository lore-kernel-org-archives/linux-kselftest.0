Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796684072;
	b=0EjW7FbllMK+yeL3ei3LuLIIhFsx9+BifVzxINuSN0sb8y0F/PQhMsBGh9pcpj9a8VrX
	 IoV87sgbbW8UkYblzpFUDW+Q1tvoFnQtkHPxdcC8ccsHJWYV6MSkaJ3ZmhKe5mkrcvUfk
	 ik0wHrAk4KmqqbuVxhP3XCiynQGEBiewflHa47I1v2hsXEXPgCP4dxr2QlQlK3RPWFk1E
	 Vv9mzL7jQO6axh0L6J0AbxrKm5AwSVQPJ89DBsJM7wFUjdUDhXdNydkJhL1vWdv48Icfj
	 aw/4FughgvxH/ktrAu9Exy8MtyUIryUrVEO9kaFy0alHacVYKdEGukGyi4ylPrmOuFg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796684072;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=StnEajOayiEvPrGlO+IUXIheJwi7kfs4o+/oCZREBKc=;
	b=xN2b5LPprymTR9Odn0jQKRYBvHMwr0/zma1CsrULy2eBOQmQMcKYDY/A/K4RN0dQpWdM
	 QHNoF7q8wX0c4+CgZEhkIlFYz397lzNLAnhNlzktPFyR5+/b3jCThoGf3yUKkdO4zxP8z
	 AAxP+ldWhs8gDrqm6INlfrrucXTegsY+xMOodUmP65LwFF2DKQ2mxHXtSkcEkTW/yQkmp
	 b0ODZSDvl9Bzd2MexAbn01r8lkw7MYxSe2idvIyE2D5TizuQ8obxZffeYUh0XFaohT5gs
	 FsSFUdD4RplbrIXsgejw2P4O0OPxaVSEAjLDHuX2yEveO17ifGjVNWuGyOcKB7amHbQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="SPkk/OeV";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.170
Received: from mail-oi1-f170.google.com (mail-oi1-f170.google.com [209.85.167.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E53A5606A32D
	for <linux-kselftest@vger.kernel.org>; Mon,  7 Dec 2026 22:54:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E53A5606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SPkk/OeV
Received: by mail-oi1-f170.google.com with SMTP id 5614622812f47-53ec2cc397aso2285736b6e.1
        for <linux-kselftest@vger.kernel.org>; Mon, 07 Dec 2026 14:54:31 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796684071; cv=none;
        d=google.com; s=arc-20260327;
        b=KbaS/Z/Q+luAxw0rMee2ijjPp+5Z7Hyxs5a+/fvVqFi4R42Dgju1qHJ+htJc6NRqDk
         9AnShlPE2zJVDgAbKCoiTSoJyrZLcLn1V3QR8pQKuYYmCgJDLjyuCP87DKon3PRUTlZM
         CT7RSzWAyfZaif+JVuTTrXD6N1VHgbIYBHjwgGuYADSwVCw2QuYV+V0pbPmOrG3wd+Dk
         mpU4mKnY5L6yeDcZb9RwdaflC7ol4y2eql+KylDdKsifB4jhcvMb2DVXPaHA5ii/gK+a
         E6O0lPZv6qC7TzLGb3pbTY5Lf8U/DgTD0ENZGUfYuKS1qWF8Q9FzQst/qtQ/7zEbtIKm
         sWkQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=StnEajOayiEvPrGlO+IUXIheJwi7kfs4o+/oCZREBKc=;
        fh=mUCA8qjRkGE5az+xh/m7s/7bV9R/+qO2tY43IFWnExg=;
        b=nP34K4sqnRK0DDUOSOd7ACqOPz/NNuu9+evoAi1cpdLLClIyrECCUzhdD4qbAM/O4U
         04+qU13NPjVEVoH9CGroOCFZNNSJmArSMe0n/s5xgUsTskMobYEa0g8t5gkYof92RvCC
         BQ346m0Qs+MmapInu9yP4hyW+Ht9cAfROqzX1yFyFdd0dCew3jvL058yfdP5YMm56GHj
         ihZIEO03jUuYcFpqPnHh/6yGTe10AlpDyfXjicqxUJram7ZUVEhS1PeRpzWg2cQQPrbF
         ibgaPr7Nl4COVzNDEqaMK5gUnFsjrrRkMXkaflBexyiqPNLC5aosGiLINwdi/+Y+YoPM
         KSSA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796684071; x=1797288871; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=StnEajOayiEvPrGlO+IUXIheJwi7kfs4o+/oCZREBKc=;
        b=SPkk/OeVrCI9OTa4QVCPPW0wDzBGyRNFSlvqlI2nEMmX1iPNc7kxx2fM5IcWnLy2Zt
         +B2oVdphzS1wqCJqdAdsr7PPy0HApQiipktg5EUyPhoeJn0TpAFyqN3UXjaPPjiEuNNf
         h4Nbz9T/UXCxFHaakdVI1HBH4/WJHZiBEbfZbDCvApnjIorA087zsCTaAVzv4mvytz2/
         CMMViL2ApVmz0UoKiPgqtPBq2LAD6NSZc14gQSUG6teM+xCriG/Rvf3xq39Hc0753R3r
         Cdk/npYponkXZAzcuuGZ1yzBKgKrJc4RoKckUAdW7Je5Achxkf/liHe6SPsSdro8BRML
         q6AQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796684071; x=1797288871;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=StnEajOayiEvPrGlO+IUXIheJwi7kfs4o+/oCZREBKc=;
        b=ftX47hXxOSJMQSn1SNpdzlwogx0oZAtjMfiDsuyCV3vcbwxzvLx4SBDTZyZQ3jmXiW
         hdQ0ETPnlq8ngBOJG81IU3IVh1lISDdAYOiB15//3xmh+vyTxLZbysEkoR4eUifT655r
         2cXBa0JrVs3xfbs1rggsFGe5yoCK9NZ7ypDGyd6BcqMP3Gz5mgQ4Y7z2o9t34HH9j97D
         54cxF6QY5gC2zio+GYh33RdiHtV5Eg6KyXEtXQVQejzC4vCZAOWEqiezeKSAWQ5jhl6B
         /dDDSXePal4meRWKSB+lM3JJ6tvICuGnDBSQfeYOYsBbeM4LtzzFHlZ+zc7/wezRjcuG
         dcgw==
X-Forwarded-Encrypted: i=1; AL+hErFlZjWqEDib8ZekvIUmjROP4PSCW2W6YPZMySLSX1iNLJBUCo6FZhGBMgdBKzo7xn2FuWlubG++6aWTlYBS31k=@vger.kernel.org
X-Gm-Message-State: APuU4Z+EmPra2XKxF9KxKn51wc96l72hC2xJ2Zt/5WVpcwTKbeE6sWSN
	+a+reDvj4445rjupWnGvKNdTqkD2zAi81dz2UoSP5Qwh8ihRYXSNaB4aH1M2lsCvKnbNQHFcTcd
	mGolsd+9EgbFB51OafxU97IQt50oh+kA=
X-Gm-Gg: AZFdTZfg0yDQ3vXzXPzWvrVG6PkD6GI1qfcqm6ym5RpW0JtXiD7ezq5jQ+QoCzCeWaZ
	Aw2FdclxNeEKCmXIl9M2ZMczio51BlEwPVJak+fAvMo9LhkQBj7TeuENehUACMrBUFXq900hUum
	4edTFKxPqhcBV9195RrmdmYbF2tM8qg1Lv8DEhJAksuvWtlTlQRmxCdSY2+wiEQnCPLxh30mWyF
	NiV/BspNVmN6KtBtG24v5Tvb2ObqY2+GkOvUkFQsZpHyaMwkiPlCBHRmQ7k6o08vhTAYNYQPg5o
	HaFW2rgR36G5j77FM4/5ie9ahV+tlIGkx5CrAl1RuhGw5lWBEYwrVQrKg9EocQCnTebPDs6Q1oG
	9cUFIioeLKuXBs0vlKttC+AjceNUVUIHNInGCwGL/q1jWS0q6HYPm1sh5LIWZE5cbmhPT
X-Received: by 2002:a05:6808:320d:b0:53a:9d3c:caad with SMTP id
 5614622812f47-57f207bc00cmr11383882b6e.25.1796684070836; Mon, 07 Dec 2026
 14:54:30 -0800 (PST)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207212227.1207691-3-priya13swarn@gmail.com> <7d9d9c4cdaa2a43d5762908fb31f508a34ab91e4f5aa6e7c64a1989b240b05ae@mail.kernel.org>
In-Reply-To: <7d9d9c4cdaa2a43d5762908fb31f508a34ab91e4f5aa6e7c64a1989b240b05ae@mail.kernel.org>
From: Swarn Priya <priya13swarn@gmail.com>
Date: Mon, 7 Dec 2026 14:54:18 -0800
X-Gm-Features: Aa3M54ogtoBoRxMii0ra7GNTLc0i3WcKrhj9kcGBnN8O5sPYhMV9cvF9lX-vGzE
Message-ID: <CALwH25TAC0T-rkOJT=hgQQ6Vpds0qGTSe8dFx+-y5nZ78AG1Rw@mail.gmail.com>
Subject: Re: [RFC PATCH bpf-next 2/4] bpf: Track 4-byte spills into the half
 of a slot closer to FP
To: bot+bpf-ci@kernel.org
Cc: bpf@vger.kernel.org, ast@kernel.org, daniel@iogearbox.net, 
	andrii@kernel.org, eddyz87@gmail.com, memxor@gmail.com, martin.lau@linux.dev, 
	song@kernel.org, yonghong.song@linux.dev, jolsa@kernel.org, 
	emil@etsalapatis.com, ihor.solodrai@linux.dev, john.fastabend@gmail.com, 
	shuah@kernel.org, linux-kselftest@vger.kernel.org, martin.lau@kernel.org, 
	mason@kernel.org
Content-Type: text/plain; charset="UTF-8"

> TL;DR:
> - Turning the slot into an 8-byte spill may break get_max_map_key(), so array
>   map lookups without NULL check could be rejected
> - Narrow-fill zero detection and the other half's equation are also lost,
>   possibly rejecting previously loading programs

Thanks for both reviews. They are right on all six points. I checked
each one against the code and none of them is a safety issue, but
several
reject programs that load today:

- get_max_map_key() no longer elides the NULL check for a 4-byte array
key in either half of the slot;
- 1- and 2-byte reads of a zero high half are no longer 0;
- the equation of the half farther from FP is lost;
- a helper or subprog writing the half closer to FP scrubs the other half;
- a join or a widening of the slot, or a dead high half, loses the
  bounds of the low half.

They have a common cause: patch 2 packs two independent 32-bit
variables into one 64-bit spilled_ptr. Joins, widening, equations, map
keys and
helper writes all treat a spill as one value, so each of them would
need half-aware code, and widening the counter in one half would still
wipe the other half.

Before a v2, I would like to ask about the design. A slot that holds
two 4-byte spills, each with its own bpf_reg_state (or a second scalar
for the half closer to FP), would keep each half's bounds, zeroes and
equation, and joins and widening would apply to each half. Would such
a
change to the stack state be acceptable, or would you rather not track
this layout at all?

Patch 1 (a 4-byte fill of the high half of an 8-byte scalar spill)
does not depend on the rest and is not affected by these findings. I
can send it on its own if it is useful.

Please drop patches 2-4 for now.

Thanks,
Swarn
