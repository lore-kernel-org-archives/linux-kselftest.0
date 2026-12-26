Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798278433;
	b=v3Li/OLEUY805E5gcPfSnvW9LY8YO80ReS5JeKsYSOwaXjoPghRBmSyCVcsBSviPesSL
	 zsX/rcGIKSWgGKHlpmNJvMXpXEywHQCtNIOSZiYbHagh1eX6KqFgLW4bYFOAQljTnJK35
	 awoyEP/w5uGfUZhAWwicw5CJAf/m18dhsoEI93aVNJ2xh9xbKV71VSl2PJWrC+lmCWJ92
	 v1GxqvFuHGCknbhAYApLDl/SwVaxr6eOX9rzSepdsJhgkny0joWh95NbbcU1XqeFKbucE
	 8Mo6it7dDzm2s91GdGgmp56rw9tLk7ehmBsQSY/knVhFcT1/OP2USc0sX6ZI6Nfh66Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798278433;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=mU4qEyYaRUyqx7e1rfBx6ePbjjik2wWJV3ulF8WIH9U=;
	b=4dr1HcOwgzk4jQ9PZ/KxBtXUZVVPK2IpKZ0L+CVa9Ej/rNs60pW7n5Ud2s7y+krutJuL
	 ppirsYhP1/pMPYeRgJu3gXWp/OWqIjjwxTXEvCW9GU8YlOXW/cesHEly/MMZgJKcb7LwE
	 e8Odz6/bWI0RnQ72couMcLARdt0mCTiJkBD507Zz4KwLAkqYH/OX9krO+VlqfIO0fnTR+
	 KrXey3JdjQ2++ixin6Tgh053EZRAwkQl90ODEMoX5hi+C69nlJZP+sfJL2xwCuEqhpM3W
	 rgPzLI80w2anSV9NsWwB/MJDsEQiB6Zc5XfvOmiqcfJ8cBYXh345zLTFD4nx+TQDtmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n1xnaFoq;
	arc=none smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC5DF606A31F
	for <linux-kselftest@vger.kernel.org>; Sat, 26 Dec 2026 09:47:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC5DF606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n1xnaFoq
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c521de65d01so556228466b.1
        for <linux-kselftest@vger.kernel.org>; Sat, 26 Dec 2026 01:47:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798278431; x=1798883231; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mU4qEyYaRUyqx7e1rfBx6ePbjjik2wWJV3ulF8WIH9U=;
        b=n1xnaFoqHO+/PPx9TC0oVW1kvCb2bOb2KHebAjI/n5a6LSmMRRaUPXNekEl9tYufNz
         mbMTxZkQ/PWgQklkSzZcZn2kKzr7t3yZEIJZmJDYJUOtBRIGaCoJG6kE2AfyH3jPh6+R
         RoyI5FGKGOUS0E8iEdv5I2cUxwsdQ8KwBO5kOWISVe5HJk1X4nqercBL9bqjF2CHDVal
         NgT0REUIDw6N/tN9d1IakVpyLkpuyNTWyR3MOIzuS0q34efFzjetB8iUVKNv+cnOmezf
         TVyAv/4Xg2VJ6FPVWcYF0aXrcOT3MGMvHPyL594rUXYPGWWDnnfLPfPA6qjNsRc61RgD
         aR/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798278431; x=1798883231;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mU4qEyYaRUyqx7e1rfBx6ePbjjik2wWJV3ulF8WIH9U=;
        b=ZB+uOuK+2Qvve2mVnKcy8KNdv7ut8n0rztmoFt72CAGR+l5OHBnGnAqvjk/Km2WZ2y
         hSSXUDBDN/XoU9zzfNRih1DAghuP8hhAlAJypbxq4xRtdzkvVmuqylQ7ytZoHHK9CVmn
         a8UqARgvXRL9IEk509QMexlI3ukO/Rfp0NsvU/EjpL52DhwJfC/VqaTwum97XdTRDXSy
         EuQ9bae4eA1qVa807sMkwso/IwRovL+oCSa1LJAHvDTFJA5r1stMtCzbxvAN9dFoJbh+
         InpmjEoagP5LW7kmcD4okfVmi64oU/v3ZMks0KAVJ7/z+DEhusFlc3eFYQoKK7dntyl6
         nsjg==
X-Gm-Message-State: AB4q+uGY8+2Mmj8V+z+Er312F2A5fVS7GlNnxXH5klexAYSBakeUUChj
	kHZI3uSE5imBlvmm6onYs93BRE5h1B5OvmbLnF9ipCqkOkBThSyDFp+K
X-Gm-Gg: AZFdTZcro6lt+pj0CzoohMfTn+K9WBBYI2u5no9Tn2jjynoKmW1WCQNM2U9MPyrrJ51
	x2uZKfy8uL/luUYMR0P9S39neLMvLee23Dah4cziEHRCksjeAog9T3MgMX90ISLM9fiq9lPt0Ln
	V9gYOb3A/z+k7Ws+JbuU9QHnJ9s4xWL0yOHDKoto19tUjha2dFPOCrmC+/45WJrKTzwVsqS5xhk
	lMEHLamCD0Yvfw3codVZMVxwRBQAK14Xpof7iVRIf4jSOZmsxcXG9NU7zINWMDe17V/ardJCzJ3
	EzaMUW/8BVHBHTRdRp+47taRmNd5Iyh+bvsIEf9Zi2p3EDFWEfykz6k09/pCcht92/VEicwUsbT
	PH7V8l/p/Ju3OWfBw0DBArR0kJbvSaq0D3eF9Z/UnYUQ69kRYzzm+gbsney1AGtTfLEEioIgkbK
	9hp3SFeXjWZvrYaQ61WJmTaZnicPER/AlMx5KPc52NIY7dhAtX29NU1DN7rf9ft9TP+9wZTkH0p
	3iJQzVy6dxrd6idX8Tmm0yLxCP0iZ1cf02Ffg/i/RCQeZwED1Ym0R9a7lPvxVN5W/YQhzf2BDiS
	n0SYvA3BMN9sdJGUKg1Qsub7Gcd5tVYncG9YBUdwrMA50/sC0Xg94IvFELdX6R2M4slF+Uu+iR5
	PpHsYmP5xfu6jFEszDz3yxWyOu0NdjpTX
X-Received: by 2002:a17:907:940f:b0:c56:5714:9b79 with SMTP id a640c23a62f3a-c59ea82bfd7mr863694866b.29.1798278430952;
        Sat, 26 Dec 2026 01:47:10 -0800 (PST)
Received: from localhost (178-84-201-199.dynamic.upc.nl. [178.84.201.199])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a7739e0sm585438566b.86.2026.12.26.01.47.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 01:47:10 -0800 (PST)
From: Amir Goldstein <amir73il@gmail.com>
To: Qijun Xie <xqjun0315@gmail.com>
Cc: linux-kselftest@vger.kernel.org, linux-unionfs@vger.kernel.org, shuah@kernel.org, miklos@szeredi.hu, brauner@kernel.org
Subject: Re: [PATCH] selftests/ovl: reopen a file handle across idmapped mounts
Date: Sat, 26 Dec 2026 10:44:39 +0100
Message-ID: <56a24674c3d54525bc6f54a607455644@gmail.com>
In-Reply-To: <20261226045622.122904-1-xqjun0315@gmail.com>
References: <20261226045622.122904-1-xqjun0315@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Sat, Dec 26, 2026 at 5:56 AM Qijun Xie <xqjun0315@gmail.com> wrote:
>
> The lookup in name_to_handle_at() can leave a cached overlay dentry
> for open_by_handle_at() to find. In that case the test never exercises
> ovl_obtain_alias().
>
> Unmount the overlay after the first open and mount it again with the
> same layers and idmapping. Reopen the original handle before looking
> up the file by name and check that the uid and gid are still mapped
> correctly.
>
> Made with an AI coding assistant, reviewed by the submitter.
>
> Link: https://lore.kernel.org/r/CAOQ4uxjPmHrfkHx55dDcFTkfoCD3s=AvBjg2b-4hOCd26g-bjQ@mail.gmail.com
> Signed-off-by: Qijun Xie <xqjun0315@gmail.com>

Applied.

Thanks,
Amir.
