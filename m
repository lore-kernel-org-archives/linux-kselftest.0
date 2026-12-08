Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796736911;
	b=l/V7IMspnCNv8uliR1bI3gpNezg5Zw6Lp7ZoDcAAIC76pEFqlbvY5rrCFLCMk/eRaKJM
	 YO8gmM58IA1vq7T/wVSGhsq1bYDaD0+U2spesv22BaeqMrSoLnEjON3zNuP+oKk7xvOtf
	 W5YCt/NFAiad3wvxaLpayJmrfQuY5aOWMV8e7um3g5H4XtwwApdvE2swAh7HclNf+dj1z
	 b89C7ID7WGzUIJQ9Bc5gTm1FvHXLzpa6wNFYFqdlqijJBls308SgZfJ9mSebD3TF7qIrV
	 cgixZQTXT7fAylW09D9Ao/7pHh9/kOyPrX6pxXK/Bu7p8/SdDYyN4FQoe23A3ekJ+Gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796736911;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:
	 DKIM-Signature:Mime-Version:Content-Transfer-Encoding:Content-Type:
	 Date:Message-Id:Cc:To:From:Subject:X-Mailer:References:In-Reply-To:
	 X-Last-TLS-Session-Version;
	bh=yV99h9XnNzrm2qJ7QtIgMeJR9IJtzD9lLNuKMAKvayM=;
	b=anv8oGFV2Ij/asRsEggcR88yqzypUMmEw2MiIkJY4w4ahpRLw9H17+gOFRcPvLANHqfN
	 AFUM7GobIkmwL71wwClKvUSXF8YzEzMGlpnPHIRBnjMLl5ZI63tyMtIAWKm1Wx3w7NPT2
	 IL1uoa7puQcHd0FR/Uk1ANKO2Dp7IVd/BKitzGJBbAvKCkeEeeOkgSj6G7Mkf9sjEa3ZF
	 5QFUG/Z2Awm1hsMhMvrtyt1N48qO9KATP6U7i3N1Xn87BwFN7dBkmbiqOJwO2zJjo6CPZ
	 vC2+DXWBk/SIdM9XxYNss02ywIoumprM3BRKOBA18vJQWYdT83wt1h+BiMVMvOuSm2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=marliere.net;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=marliere.net header.i=@marliere.net header.a=rsa-sha256 header.s=dkim header.b=P2B6U1Va;
	arc=none smtp.remote-ip=209.85.161.51
Received: from mail-oo1-f51.google.com (mail-oo1-f51.google.com [209.85.161.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B83A606A31D
	for <linux-kselftest@vger.kernel.org>; Tue,  8 Dec 2026 13:35:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B83A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=marliere.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=marliere.net header.i=@marliere.net header.a=rsa-sha256 header.s=dkim header.b=P2B6U1Va
Received: by mail-oo1-f51.google.com with SMTP id 006d021491bc7-71bb0f27587so2766026eaf.0
        for <linux-kselftest@vger.kernel.org>; Tue, 08 Dec 2026 05:35:10 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796736910; x=1797341710;
        h=in-reply-to:references:subject:from:to:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:dkim-signature
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=yV99h9XnNzrm2qJ7QtIgMeJR9IJtzD9lLNuKMAKvayM=;
        b=u/hizAifWOU/mlYmQycAkmZwaW2jdvt1CQNyqXg0cEAPy3BEW2UcwBPMpK1wXH/Vzg
         aJJ6fM0dw1ftKTKNnt65Xzf56EhMfRV4X5qxVp2DpDryE4k3sM+VTQmPE8LBlpP5r1MO
         5bhqt/f+IXO57AdbThYhMtC3tL1z/UdGUdLXYIGBSjcrqXu9/k/EHoMp3W2SmwucUSwq
         dFGOPZYg16EhNkW90IlD1MO4O2uU/sjwOyTg5bwDgBz4UzekxpO0rHan0Al/7vp6b+bC
         kJHnGIbJ3ZVF7hSCZxP4h4nuqnliVOgmZfwrqRHs3jU4+qyO48zt3f0IDeoO02itIgAN
         mVCw==
X-Forwarded-Encrypted: i=1; AL+hErFFgmHtecyNdbn2+CVfq7N3lxS25ijRo0LD0DKmAiHyFoTUHub11JtAw7XekTbVMpQZDklLRWpoNNsbFXEdJkc=@vger.kernel.org
X-Gm-Message-State: APuU4Z9AycRhxEr7kUjR2g8pUB7Ty//JGmhe5/NHnCz6dMjLWTRI28aJ
	lfSlAwmjuk0QhlvPucdi8bnSyYJjjWERgDqeqjj+m1CscaTYwr93Ahwq9fdYKP4rlBw=
X-Gm-Gg: AZFdTZflijyyyY8OZ+ez+ujyrzgzfhaOBhF3dPBdTIv7R+iFXPFlM5IOvWit58ujvdq
	JU1QRTj1L9Tmhl4EymXSdlhdadBFIpfsnjZWpHgsvc6LdrDo90umi2bKoWU87Fp05gMOAGz5J+Z
	vRkUMrt7y8lEQ03f/VX1Zow7Fgrg9a7ul4no8i6jFEBqYnl6NEHPlJI8uo03ukYLoeWt2I4+HaV
	KM9MyBSjT/ocfPVSujRRhbBTNt+Du5wfWQED1QQh4PMJUuRY92kJ/6/vrxW29wiXI1QEZ5fjGob
	ZO1fQtMTWc4NW5qxPH33tcQ1JJ4jYtlXxdR2TxVZohf5pwA5Qu7qXzycVa9sIHLOBMGpaJcEOJI
	iIYtfSE33hIxFWkpzVjR6uSyrZXWvSrjOAIW30enluMeXBLfSud+B+ML8YEhTJ494+pxyT/CNgl
	G5ufgWKiBZZJaAHKHqnpNwQ8Ed3OpswxAwy92YMDh1JPtA+e64rbJaTjZW8sBhgJuI0KaAQ1fx+
	L1fmb/GHwGZYx41UIzXldZuC/cfVrysLVXYVIZzeFMn5bAJ3oC2lWFE3wm/bCoyBB0pGyu5OW6W
	bAH/NRygJrlLMhDgO/T+Yj7X92b9aBZl1z/0tdcC0Le0TR+gkdBbeYp3+4n+bmoVkByVdW4I1Hz
	CfcJ5RkLU4kyN3H+L8Ow/2fQ1lRIP7yI=
X-Received: by 2002:a05:6820:a70e:10b0:71b:657:e436 with SMTP id 006d021491bc7-71bf22ce449mr7340347eaf.81.1796736910061;
        Tue, 08 Dec 2026 05:35:10 -0800 (PST)
Received: from mail.marliere.net (137.65.66.34.bc.googleusercontent.com. [34.66.65.137])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f81fc6d4sm13465578a34.11.2026.12.08.05.35.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 05:35:09 -0800 (PST)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 2FF40616FA;
	Tue, 08 Dec 2026 13:35:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=marliere.net;
	s=dkim; t=1796736908;
	h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=yV99h9XnNzrm2qJ7QtIgMeJR9IJtzD9lLNuKMAKvayM=;
	b=P2B6U1VayntwfCMxwb8Q9LzWRtYeXMrjr/hP3Aw2YSFAOeBUfdlWETnzlsGIfztNJxrfTl
	nlUSuHffIN9s9atYm9Jlx3BuOOehF7mJwEqqDoXOySea0Qi8U5HoyUpwDBT8qtvAkJDi+g
	nDLXPE6NZp8OeZGGmzpUGosTCZSTGinwOmKnANZQIGgCvC8CGIz9aQutKrpVIn8BBLCPa2
	1phhkpttVVGaESFOf019jc6hBXXoPUd3YgZf2LbKvVakgndws7seCMYlomusSlGOLCZC9q
	XfA7zi+TJfvOJn2O4NXb4kFnsuUYJqg6a7FxH0WH13RGwfF9shF4oeuFVaRZeg==
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 08 Dec 2026 10:35:02 -0300
Message-Id: <DNFE2Q9R156I.12TZTP6LO7FPA@marliere.net>
Cc: <broonie@kernel.org>, <david@kernel.org>, <thehajime@gmail.com>,
 <rbm@suse.com>, <hangbin.liu@linux.dev>, <davem@davemloft.net>,
 <dsahern@kernel.org>, <linux-kselftest@vger.kernel.org>
To: "Wang Yan" <wangyan01@kylinos.cn>, <shuah@kernel.org>
From: =?utf-8?b?UmljYXJkbyBCLiBNYXJsacOocmUgKFNVU0Up?=
 <ricardo@marliere.net>
Subject: Re: [PATCH] selftests: kselftest/runner.sh: fix netns mode for
 non-bash shells
X-Mailer: aerc 0.22.0-54-g53c95c98ab7f
References: <20261208131638.374679-1-wangyan01@kylinos.cn>
In-Reply-To: <20261208131638.374679-1-wangyan01@kylinos.cn>
X-Last-TLS-Session-Version: TLSv1.3

On Tue Dec 8, 2026 at 10:16 AM -03, Wang Yan wrote:
> Commit 9d0b4ad82d61 ("kselftest/runner.sh: add netns support") used the
> bash-only '&>' redirection in run_in_netns().  runner.sh is sourced by
> run_kselftest.sh, which runs under /bin/sh and is typically dash on
> Debian/Ubuntu.  There 'cmd &> file' means 'cmd &' plus a null command,
> so every test is reported as PASS, its output leaks to stdout instead of
> the log, and the namespace is deleted while the test still runs.
>
> Use the POSIX equivalent instead.
>
> Fixes: 9d0b4ad82d61 ("kselftest/runner.sh: add netns support")
> Signed-off-by: Wang Yan <wangyan01@kylinos.cn>
> ---
>  tools/testing/selftests/kselftest/runner.sh | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
>
> diff --git a/tools/testing/selftests/kselftest/runner.sh b/tools/testing/=
selftests/kselftest/runner.sh
> index 45fb8ec38493..91b05b0d6e15 100644
> --- a/tools/testing/selftests/kselftest/runner.sh
> +++ b/tools/testing/selftests/kselftest/runner.sh
> @@ -186,10 +186,10 @@ run_in_netns()
>  	fi
>  	ip -n $netns link set lo up
> =20
> -	in_netns $netns &> $tmplog
> +	in_netns $netns > "$tmplog" 2>&1
>  	rc=3D$?
> =20
> -	ip netns del $netns &> /dev/null
> +	ip netns del $netns > /dev/null 2>&1

Reviewed-by: Ricardo B. Marli=C3=A8re (SUSE) <ricardo@marliere.net>

>  	# Cat the log at once to avoid parallel netns logs.
>  	cat $tmplog
>  	rm -f $tmplog


