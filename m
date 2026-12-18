Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.129.124
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797588586;
	b=oR1bYjAaqgzK8+ZO2I+WaxmzFNx3k1++rK/RA87XMncZhbPlT+98Pn4/DkHQvksjIqAm
	 j0gBG76Sa03lBUFccbZvu3ZuaUAD+UsikP3/KZVRZ25K1WuHLx1YzqE7CEB4vsMvllFc4
	 F1g3WqX5dgqItGo1aZReGIPyR2YWSAnbCsDLNHP9UDB4qdqs4yPyNhKXiz+eeBUDaNmVB
	 5exGd4H3C88Ck5MGsYiYGtb0Ap/qXOg3wosqX+90oVdktMTZUjv+wg0oUkdcZab9YbV1u
	 cuXUwqs6vTAausp5GD0aCC6kC6J8lrCjvWkBHoz16kLYbbpLHNbS9jSq1EMNoNj05YQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797588586;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=XRZ87xuByXDMYw8Aym8KWSXzQCJDhd1Vs5LSxOR7R6s=;
	b=lpJZuQNx6LklMEYKLKXgJd2DebABKhJuJX7+OyQtcdAlhaPHEHsNlCqzDVLgXEmK2wTI
	 ORBQGvG0uVcEKfPLqr9W7+HiqC67r0t2psPbYN2NPNccxYfjyhYX521M51mUblvSvkxDp
	 OJhw42oNvqyg6LcPUx9cG2LFQd2bQk5UpA4kweifHdnK654qOhQlvt9zrxYRMqdwTykOZ
	 b7Qd5YPdFDsCq1gF3kOdlmXJTKRq6lvmJGKpEUlKX1iIwHxMlc/ioW76WWFAUq3FSVHgB
	 0tJTt0rpX3Y+AQRtsKh1VjFk9gdNA7hJ7L5CcXQ5M09kRVtICFDJn2kH5BZ8fT14u7A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="dSaL/Itu";
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=sIavK1zR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 243D5606A681
	for <linux-kselftest@vger.kernel.org>; Fri, 18 Dec 2026 10:09:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 243D5606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=dSaL/Itu;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=sIavK1zR
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797588584;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=XRZ87xuByXDMYw8Aym8KWSXzQCJDhd1Vs5LSxOR7R6s=;
	b=dSaL/ItuHB00laR/XkKTVC5a+ziSIy3TG6rcAG5CZh+5sRbN1iIFjgwliD4XXrT7xX/vBA
	2NqFZ0+h2C+uo50c0vUQDJivDazpvsjFWSYlXgqW1QQlr+6PdH8wD+cW3z7smOgD6nKquG
	laLT69MpEBFq6oRs0KJwdY8263XjxC4=
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com
 [209.85.160.200]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-63-m6M_9V4uNC-Z-tgoO8tmLg-1; Fri, 18 Dec 2026 10:09:42 +0000
X-MC-Unique: m6M_9V4uNC-Z-tgoO8tmLg-1
X-Mimecast-MFC-AGG-ID: m6M_9V4uNC-Z-tgoO8tmLg_1797588582
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-53635fe2335so3086701cf.3
        for <linux-kselftest@vger.kernel.org>; Fri, 18 Dec 2026 02:09:42 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797588582; cv=none;
        d=google.com; s=arc-20260327;
        b=IoeSmIZZuU7A+xmbmotCViycRdPOzMkYEF9Q+3UUKMy8Jx1NC+pKf6l5UkiCB+ZuDH
         yI6h5bmu4XmL4RUZ+BVtU6Mg5Uq/telcBRfTUIcRzJWllbC+5ZfgYPVFLoZNTeyYwEZN
         4QOdDj39vqi+LJq4LeGbJERFkM4lUSwoqAKguVBOzfr4aWdDjA3NfBhOwm2Ky0eNGRJY
         DIDQCHl430NZEB3UoeX/ezUsM5TkZpZWrt6MsrKWULCtebK6q/hy2Ty2DADThqa7Dyd0
         cBgbSYxJJvk47QeAwTyJLMOS5TiuOfNm0jiAWmjb9B1Xd0hDWBLnF7Ruapbxqe6BRcBn
         Lwhg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=XRZ87xuByXDMYw8Aym8KWSXzQCJDhd1Vs5LSxOR7R6s=;
        fh=/qw1TVXYEOqVvVl9ju9VPSli8qZSYY9TbHCoLpCtVSE=;
        b=MIeRCl/ktqxVCMW9A9GLuE9o2SK2zadFssZxoToulV3VWUR9IsHkcziQH8Ae2AtDP2
         ge0kyjEitilxnGqRTwKIvx2LWgR7F4n+Xu+7FMAV/6bC/GfNh0nw/xT1vftJCQFB2ghE
         A7+WxGJwo9ugNoPVq0u0PEpg53UZg0Yajkp0fmNCpzDEPJ58M/EQHZDtr9q03ycvdmtQ
         sGOKC7u9huY6IqTW+J8IgBljUaI0Cgkb4gml8RxL5pwb6XwEaeHX0bnpr0Q77DCn9WJo
         oIPlqZOW4+R1WsHiSE4D8TR/ESPcmOyCtbcxzOwvUBV+GFRAF52KS2u3jMaDsDXlk3pV
         kiWQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797588582; x=1798193382; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XRZ87xuByXDMYw8Aym8KWSXzQCJDhd1Vs5LSxOR7R6s=;
        b=sIavK1zRiKpTjWedwS3+8SPxXo/vvFk2FJWaMPUcys24ayq+5eA0cQuYhW+eQGEH5v
         ZcPNwhjDoVIh44TcKHsftfGi+oyc+0nZprMm2b+OkpPrq8E3Kl8mhiJv60s+RRTg0ac3
         eShCpxpIvj93kOvVkD7kN80FRhj+uLlQ/kMjqjarpQg33z6+zVkpNiDfCdELrxsQsKLR
         BhPziLsS7H5SopCykt9jyAUM6h8avlrnfkNPh+JSERvjzI9uQjOuNH83afem6B+3fiVy
         AJsTOmNeNBx7IguxSWMwYNk4VtLNZX0PGv5HO5/RZFyHe3JmGfK9V2s9Zg3p0EUfInXF
         5n/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797588582; x=1798193382;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=XRZ87xuByXDMYw8Aym8KWSXzQCJDhd1Vs5LSxOR7R6s=;
        b=z6D4xU3boqn52WMDF3hbLCSzrr+bxlGiTYiySG6n7Y13KQebmScYYt0Og1Amf+LNK3
         0rmUVA1eRsyY+0bNoGHEMFuMpJYSPKmMONQceRwuoRnXqzjnD4W74MUjl9GjZJ2Cihn1
         9TvYtvptf3dH5745K3F1VjqmWFeaBAjuaKdQrmVEg/XBP0PESYEQEEnJXXbNvg5R8Xkq
         ULxf7wBBcAIo69GJIQAM9hH7POyHw/iQIu0tZTd5J9xm/w31j34DNc+ewBgBoRJVDMji
         eOMpVaUDKdh3tjLniWHe7D35Mb4R/ixv5QbHp+K43J/pWyqNKpHhsCkdnBg4EPzaAAGd
         LtDQ==
X-Forwarded-Encrypted: i=1; AL+hErHHj5o0hjBBarhV8JHlOfTVqHouVJIO5mzM8NeoAY4BHYlN/Sc/Ayl2jlwnsSbONfsM4la8snuTiXTqRsaw9/M=@vger.kernel.org
X-Gm-Message-State: AB4q+uEIGDkpq1pusbH3Ur+q4wdu2XejLwGNVMLdQOqxJJ0ov9ThREJf
	jyxMd+UeSs1Zyv4QiXFe9DPd65pEhGvnYYkeoMuSR3w0yqn6eiSIuJxyMkWyYrJUWLxdjlKP9VO
	IGLYaEQyVxnDR3Row3nBt1QxpNGYoYYclqqiilYIe1IM5KW7I0U6NcWYvkbiGJNJ6G2ObxWA+is
	qPS0o7N73WbLAenZMY+r2Resl3pGmhaf/gtrR5fAkYnDX9
X-Gm-Gg: AZFdTZc23sdVuhsejEVDFh4PXZ6NuNJlBHbLD+4UxdI0QZIbuyDSvw6839UbAg+2lNv
	Di4uESkO0RMxfiK55GuekzheJ/Ao3uuwg032WpHJ108umZhQbjfoMRTDfnUjgETh4ggxk7QI0V/
	i3kpNT2/Ca8g+FR3vfsnxG+UBJ5m/ZLZQKkYnEib/LJ1ibQ9IWVmb+GiK2e4hGnlucaA==
X-Received: by 2002:ad4:5d42:0:b0:923:c21e:5b1c with SMTP id 6a1803df08f44-924535f27fcmr110551006d6.5.1797588581861;
        Fri, 18 Dec 2026 02:09:41 -0800 (PST)
X-Received: by 2002:ad4:5d42:0:b0:923:c21e:5b1c with SMTP id
 6a1803df08f44-924535f27fcmr110550706d6.5.1797588581427; Fri, 18 Dec 2026
 02:09:41 -0800 (PST)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215110149.39630-2-sstamou@redhat.com> <20261217172743.116394-1-sstamou@redhat.com>
 <ayTkc0rfokDCkoYw@fedora>
In-Reply-To: <ayTkc0rfokDCkoYw@fedora>
From: Stella Stamou <sstamou@redhat.com>
Date: Fri, 18 Dec 2026 11:09:30 +0100
X-Gm-Features: Aa3M54pPv4c2Ci1TV9Kq_Ty_f58D2EC_eOoX7aloB3n_CPSOvLT3yTfVC4-ultQ
Message-ID: <CANf_8NFRROq0GxwYbLkcxmENr5XAViubCWqTMgDTABtxF5BzQA@mail.gmail.com>
Subject: Re: [PATCH net-next v4] selftests: net: nat6to4.sh: clean up network
 namespace on exit
To: Hangbin Liu <hangbin.liu@linux.dev>
Cc: davem@davemloft.net, edumazet@kernel.org, horms@kernel.org, 
	kuba@kernel.org, linux-kselftest@vger.kernel.org, liuhangbin@kylinos.cn, 
	netdev@vger.kernel.org, pabeni@redhat.com, shuah@kernel.org, 
	willemb@google.com
Content-Type: text/plain; charset="UTF-8"

Hi Hangbin

> > -ip netns add "${NS}"
> > +ip netns add "${NS}" || exit 1
>
> Here is my bad. I just checked the iproute2 code: `netns add` always
> returns 1 on failure. So this `exit 1` is redundant with `set -e`.
>

Good point, I will keep just `set -e`.

>
> BTW, please do not reply the previous thread when you post new version.
>

Ok, I will send v5 separately.

> With that update, please feel free to add
>
> Reviewed-by: Hangbin Liu <liuhangbin@kylinos.cn>
>

Thank you!
