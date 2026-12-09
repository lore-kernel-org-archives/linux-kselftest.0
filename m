Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796847624;
	b=072vEbVB2sHnu2wep25IAZNxhRv9fLcqKElPN4eiBq9Yt3I8dp/3XQWrypImTvztlT2/
	 SdrzdxajUfAQr/mRIPXcUTCoYusCZekxLzLcqxIQv1wn2B64gPokHASvguv6l3c432BzK
	 cA6E8XU7Z3FtT2Fv+Jia2jOr0LTMsmdUpR3cKcTXFbgCRs43ljB0I7B4lTv4YZmWnl7R+
	 XKDVKvRdX6Sw0VkyMKnsUdhPwy3JdKWI/6nqzV4/h+kNs6ybdqUi0wNWx7mBLRfIQ0CY0
	 hVdCOg4QK96rDpMS0FDB9H+ISousgkpWLOLd+3p8yb1MSKLPaVTZH2H5oBk2vGrDAWw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796847624;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=aJG/NKrsBJv4JmI1u930pSjgb1Ky2h18X+FyDxn4JPA=;
	b=S4z6BeozssE03pepQ/y/ekH8b56SX3Gn04IeK0jEFmTZJtmc8BMjQSls9xQontAkX0QA
	 cSv6YSio2nTq1BOqjwNdQLVJGLD++5Ag0W0F+9VpFtiUxdFCzzwVvfqfyjQnJAXZtAHzf
	 W5Hfpq94C1leMQqMK3vnBfpjMnmZi3L6p9z6dWWZtbY8g/IaTSt++ZADiwVRp6wW5PN8X
	 EXU/OayFxJDKA2Xriuifu6mE8hCmbxgBhH1uJVmJp15oMBanPBmnTpp5saIopE33LJcEt
	 Bnu3SA0oDLaJHEvbPWPMoHCfmdlSUVeCt6BbVwdABRonkE6Cjk07Gke0jeTJIc1uq2Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paul-moore.com;
	spf=pass smtp.mailfrom=paul-moore.com;
	dkim=pass header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=JFhdqVQY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46FFC606A325
	for <linux-kselftest@vger.kernel.org>; Wed,  9 Dec 2026 20:20:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46FFC606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=JFhdqVQY
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f0621eec70so12310475ad.2
        for <linux-kselftest@vger.kernel.org>; Wed, 09 Dec 2026 12:20:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796847624; cv=none;
        d=google.com; s=arc-20260327;
        b=OtyldX2csvqE/ehTCzmGOB0YdcJRzH1AwZk67V6bwF917FfwVxYyXq91Kw4z+o5Bz0
         CVcwN8CEBLOoI28sJ0KzVelhRrCD67i1CMPVitg7YtWx29/QSDNg9921OGkVFQQjmYAc
         uIEwne2j2wT26HFl6e5jHHan70STpNmyRMUUyWkh9qGzSM6fTNf1jKHfrPYrYVLYD+lj
         HeWZeyaxP/OxjqUbexa9gjVe2vk7QOPVMi5R+vm7GZYLHb8+CKsrfPFgsLBw606NN/ct
         xU9YqrcmBkZ+l0FplWdEndknLeYjCLheJ/qv3GDVyMOGrwdW21Wn3QkLn7MkTAtGduRF
         89fw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=aJG/NKrsBJv4JmI1u930pSjgb1Ky2h18X+FyDxn4JPA=;
        fh=bu23sxOIvQbhKvfprhp9gFkmQXRFkAP6lk6SfWDTCVQ=;
        b=MYx7x3+ZlDZebGW3iklSHQX+Pj2JD6h3GMZhE0xfh2EY4AP/Dk1h/A7DC8N8qo8hbu
         /j2sHaXQ1MKan7CGHlbqbE61B3qUUXnd8QP+2keFJd+qfxQMjrnHDZh8PLDlYeS3mCua
         MWZE9S+lkCFtQkGnEsO7YADghYg+l3aNiJ34YAzNyVCN54894HQ2+Jd2/hrENIliako0
         vZn4WTR+SpRrtM1JFecX023Zc65xF9Rk1gXahHS+8R5pCZiPs6adkdlCMZixA67zjCfG
         0rVYknwG7/qCVzY2oGRH4yyLlx3pRxzlNUuXOyZ8Jt+Vzg9DkoscXYarO2K8WIWTBQD2
         AOfg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=paul-moore.com; s=google; t=1796847624; x=1797452424; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=aJG/NKrsBJv4JmI1u930pSjgb1Ky2h18X+FyDxn4JPA=;
        b=JFhdqVQYmtVkA8lB0trpFjhNr2azYUrE4wH402YPt/PXWqi9yqy8TB1J0l8nR4ep5w
         FG64RDkqjFIYVTnhSCFeLEX4bmDhtxzIvbxrsjJGyPVye2FIRcK/DxHzspG3wQGaQmPF
         vhgwhQBrO69/YIh9AKdNl4Vq2BmqmhqKX3i/IWdaV4PlBquKiG1mIjSv2YXGqv9xeHTw
         FfE1S5l+1V7rSnZeNEXM4yvd7Nj62I5WlUuHpUvHUgmyKWNjxlGA8FQ4f9qAuanJSQqX
         AmChUVuYllqAXfO6EKyFVF4NoIKecgvr4WW0OT+eLdhoPcbPAQKIrX8loq1+HAw//gAD
         Oj3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796847624; x=1797452424;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aJG/NKrsBJv4JmI1u930pSjgb1Ky2h18X+FyDxn4JPA=;
        b=gt4X+jHSrXzDkvlYQMb00eeaPHl4clQJeFGRmy4UgAs0jQo4N3Ood0ruo2FSsIHsrY
         Dtv7OY6Q8KD0WxQ82A2Sz5R3QivEh/gWYWsSi8LEwJbLHpFqklXoNDZtP5LrxTKPepdL
         PtRe5dTL7WmG/+1du/S2fo+ZGxFFOR7bdzmoHbgYjNG/ddFoL4KcgWJ4MdOdWy1Ja11Z
         kxxeVAgtLzeEUyQELjz2jvwWjZd+bA3y9yjnD4251d2OvcHXNplseKT2p3pb6b0XBA/F
         kgAZOvpUVdAHL5N2r++3mkKYnx/kfSlb+hSgAltAAVPtEtMFQJC95/6IXVC4MOsMx+CM
         tMDA==
X-Forwarded-Encrypted: i=1; AL+hErE0Yx79CltgCDk6Ns+Y4TOw8tnCxRqFeginWxQD7zFm27UlUIM8iPRbJrNB6CCbvGEz2iJ03g4SM0M1hUbF2/c=@vger.kernel.org
X-Gm-Message-State: AB4q+uEeqdotjGumbJprBAqtfkFrDDrFNDGBzQIkfHb1x6IYlO2KSSvV
	GqIINriTBkXJ2yBg656cbqX27TWXCDlGCMPD27RAs/3/DC/Nk6o0iDbQKFKPYDBKvQ91uyGzM67
	8KTVFUomE9BqtlZv0SD5BfooeC1YiTRj3oF1S9Dcs
X-Gm-Gg: AZFdTZcI3XVjrKGDZMTEDbwPB6GTTQrNhUtlwn213ZXseGJsUcCsSHaJOj6MJie2sBd
	NoOHCwFlJOduTZhBQztujY+8Nguj0PNPO949NK9wCD62YxRfySg78S9Nm0s+glkOIyaK2DlC1Ew
	qG6sDOopa6+pKzIq58WYNxGFc7Xit92s+Igy64afOjHgChtdBdbHVFnHeKamTj2Pd9Z/hfdKUW5
	Ue5wmIlkh+/cyH11clxbbIddzNMmTEYtNyEb7ssS38GQ84O4Cvq/dxcaHORwnqhkEACrtfKG43P
	D7anvUABwqI7/4xa+/avcqOmZ/ZzqHg7/YUvgawOYtT2D6SXI2flMgmSXjsWzbR3znhYInI+8D3
	mV/8fkOjOnWqgL1vRKISiecJ6hyi0zexsVVHLYqRIwb+D5W5V2CvlANdgCSSLb0JGSsAL
X-Received: by 2002:a17:903:18b:b0:2ef:e8f2:ba28 with SMTP id
 d9443c01a7336-2f42c556443mr41160565ad.36.1796847623729; Wed, 09 Dec 2026
 12:20:23 -0800 (PST)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207114433.2340643-1-caixinchen1@huawei.com> <20261207114433.2340643-6-caixinchen1@huawei.com>
In-Reply-To: <20261207114433.2340643-6-caixinchen1@huawei.com>
From: Paul Moore <paul@paul-moore.com>
Date: Wed, 9 Dec 2026 15:20:11 -0500
X-Gm-Features: Aa3M54owmuuIIyepniIMywp02yzFVEgISTaNeLHCMQ4McxfLNFCSXuWc4EL9DAk
Message-ID: <CAHC9VhRF-8_nNWYGNobgMsXKXTDMwB63gugN25PTDNCgJWvr8A@mail.gmail.com>
Subject: Re: [PATCH v5 5/8] lockdown: drop an unused include and move lockdown_reasons
To: Cai Xinchen <caixinchen1@huawei.com>
Cc: nicolas.bouchinet@oss.cyber.gouv.fr, xiujianfeng@huawei.com, 
	jmorris@namei.org, serge@hallyn.com, shuah@kernel.org, kalevi@kolttonen.fi, 
	maguicai@kylinos.cn, linux-security-module@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	bpf@vger.kernel.org, lujialin4@huawei.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 7, 2026 at 6:13=E2=80=AFAM Cai Xinchen <caixinchen1@huawei.com>=
 wrote:
>
> linux/export.h is not needed since the file has no EXPORT_SYMBOL() usage.
>
> lockdown_reasons[] is only used by the lockdown LSM after the audit data
> was removed from lsm_audit.  Move it into security/lockdown/lockdown.c,
> make it static, and drop the now stale extern declaration.  The existing
> enum comment in include/linux/security.h already pointed at
> security/lockdown/lockdown.c and becomes accurate now that the array has
> moved there.
>
> No functional change.
>
> Reviewed-by: Nicolas Bouchinet <nicolas.bouchinet@oss.cyber.gouv.fr>
> Signed-off-by: Cai Xinchen <caixinchen1@huawei.com>
> ---
>  include/linux/security.h     |  2 --
>  security/lockdown/lockdown.c | 40 +++++++++++++++++++++++++++++++++++-
>  security/security.c          | 40 ------------------------------------
>  3 files changed, 39 insertions(+), 43 deletions(-)

Acked-by: Paul Moore <paul@paul-moore.com>

--=20
paul-moore.com
