Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796060408;
	b=pMWRHXI5KZxaPPqpckEvbJUEV8sOz7DL/DJQDprqy7Ym5Z2ls4XPvuIiDcUGu3j7ilnK
	 bOPcypRBk4YfrBVdLT6PYh+MppH7QikVD/+gWLNLKQ+hWaeX5FdTB6vjB2wsTt5cOceRH
	 Szh4XeO5TpycM1hmvNeDk+jEWGfdV61Zy2j9aj0fmBfoeSoent+9oS6zlg+UgW0lh4ViV
	 Jmzz2GLMRUuao3yeYasznu4ct5A7CzpvqeCPHCI36069og4RnpuVHeVdDURD2E9Wrfssg
	 UTXxeMk/iVtqzPSScd5CXGHWcz1iEJvKMrxpzRDfJ7dwF5fx3nFt0nSQwfFYYk2f2Hg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796060408;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=kmf49ltegSquNYm5xCXY0zHsTu2ZB51rPhI9ItqXi5I=;
	b=bDKDi5qCmDvISprws2kO26K528ZkYFGS55PuEQAyq7uzeHrBrJgebRrroE5jTNlaNrrb
	 QNZMzy6OqU5zJgw3uwTlY9tQsM1dCI9yWv0C3C/+8cDcAusktQ40f9qfiPulQpHHQwoTn
	 UQmuy4XzswonnZEbRh5WuBq0okFKAoO1FRcrzlSUD/Qrq+/9ZIXYS5BIYuB49k2D6QLvJ
	 zahO83d5yOZ6JckWqkGVzmeqkLB6prCf14kLKyGKw4PfCdgIbiNdl22JIdGn4nE3UB+A3
	 IGBmKR/DWiMNLhfcnmixsnZHuYz+aRnHL3V8OJMfacX8xKRu6ayxaYYgTneD9cOPEoA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=XVThRpgx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.51
Received: from mail-vs1-f51.google.com (mail-vs1-f51.google.com [209.85.217.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3A38606A320
	for <linux-kselftest@vger.kernel.org>; Mon, 30 Nov 2026 17:40:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3A38606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=XVThRpgx
Received: by mail-vs1-f51.google.com with SMTP id ada2fe7eead31-7cc0e865dd1so3597569137.1
        for <linux-kselftest@vger.kernel.org>; Mon, 30 Nov 2026 09:40:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796060406; cv=none;
        d=google.com; s=arc-20260327;
        b=IztfkVoHB8a/E4VrTBKk/9fXiBm07mEBRRzVspjiuhoo7JU2ftmO6MERuf4RjWmkgo
         XCIEnNNYbpMCfGJYQtcT0lpVLyBCmuT0Aac9IQ+Blu1ldRTztN5UUxXfJMmLaZS+evr4
         8vH/dICXj17An99CMFslpq1u2oO9sqwXxQjBygaEjRAeb/s8uN9M8fgYKSvwRFghZV5O
         ST3q1CaIuhA6V4yCfZJ7VeTmrL0Ix5dMbpmQ+FfvKgnGacESEQGxRgtGVGb9TYgLktQp
         3LpFafGqzvBmuNXe0sNRCUXNXI1b8Euegbf8nDvRFifBVpK8RPyIhqMjDvuWBdLl9I5o
         VFww==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=kmf49ltegSquNYm5xCXY0zHsTu2ZB51rPhI9ItqXi5I=;
        fh=2+7LXrUwAUTchRtzTUPRXtIH82fjnXho4zjGYN7L8Jw=;
        b=j1rWw5rJszFbYBxKe9S8vpGTdqQ9UNERiA3b7ggUQIcK86ElLHhQqaPqLwmcpJIPzb
         tr8ci1RNqfKafti+GTHH6ICVxKdHKQOuPYB5phLzkVK2Bwmneb3ZkL6iE54F8HBFsg33
         e2la6u+XvzILlDOE1QnbsJQ0BWU45n90hupUG79uCMn4HYhhKM+tBSaIRPqKr1Y4gqes
         ajIOr6jQeAPdYmqVcXJ533sV8KKcUyZEu9a6ufDvFtRxpUK8W0eOBeFeDaORtO9Q+2Pr
         PEfB0DYFK719/J64FMuElCZFn9kvdSAaN1UA8DAHmnfkWO1mIlAMzFFAH9kkDeTiAPpw
         lcDA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796060406; x=1796665206; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kmf49ltegSquNYm5xCXY0zHsTu2ZB51rPhI9ItqXi5I=;
        b=XVThRpgxDUm5lhkTn5oSs4pZr60Ze1cL/tHdv+htv8I3W7h4kxghx0pirp+fGKK7u+
         A2Qwxa7bx6yHJcKgwvVglRv3SRTjfJMsS75m7jYutDwQ3V1MHXKwgVBmYwixdHJFbMGN
         39j3Xy3j7zoGltMLjYv8CfjszaKpkzK6J0OKE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796060406; x=1796665206;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=kmf49ltegSquNYm5xCXY0zHsTu2ZB51rPhI9ItqXi5I=;
        b=xwFG77nktIXBlHXqnwRAQ89VfjHbg+pxgHT/VvEnx0ftZURnSEP8Zc9TYju8saVnd2
         3+GRygndrRP7Usxlrzze07xahGvl9jSx8w1Sm7JfwJsRhHHS48S8Mko/HkfTAWPdL+OC
         +HmNxAFLnDSTSUW1FIKr09VG2sr8usIbek2KeoepaD13hiVohXtWm1njYnEl+C4AyTQi
         QDB0TCEj5oZiba7QZbe+Z5awqyydvzSe4K3FWZux/wisQvFfRJbHDvpyUScY2eWbuR9j
         /04848uFQ5oJH5g+vcPfyfk3EXoWDo2X7V3fJahRT4dcPjK4MgMiOF0prcGmbLXBIML5
         4I7Q==
X-Forwarded-Encrypted: i=1; AL+hErGCaMBMvF18Rp3jRCUNSVquu/OhTq+lnH9Od3gCxTyTUKZbbOBr2cLgDIznQMKSUKueHd6SddQwvRhOSRKIXwk=@vger.kernel.org
X-Gm-Message-State: APuU4Z/3EqNEwSEEHHOW5fN/4b15Anc4OeNfzv/8DIitXZCAJuiGH8jP
	8xMcp6ktOjHVCEkPwQMEvN/tgGp21JsmTdxg7JrA3M2TY1jGb7Pf7QMaNciBODqoXdOOnTY1ms6
	KBnp1+p8doBVKuMfcJIWDfnlg3lNZFgNUPUL0QF0k
X-Gm-Gg: AZFdTZfo2ti8XhaMNDkh8ui/iAfy97ZuayXL1UqLFAiznVHCLlwSzs68cuX/p/E9No5
	KyUbESzsB2hKuSOSynd4x6QjBls3i11i2sf6T27lHaSZUbBCF/ScI6o4o7gzw0yjTnkgcGR/Zpe
	GczrllOfEtL8QWQzRxj6MMQQ7aoiHM+fvfhQRTXGRUESTusvh1hCA7pnk2X0a/swGXAEyNDUWF3
	SlQmQJLRzDqwvro4/XkGHTITdTRKqEpdn3NBRjYj9sMk8pqW5KBQci17DiXsaG23B+MNAJOPVkr
	gE8oYVbnd2g1o/HbLn/UHJuT8u/X7QGhzoCFtRNDyJ+kvXW3ZIiKvbcXSSvcE2Dam1RCG+ABu1R
	QnINvt7AZmq5Tux0c75u5/P05xtXKDZ4I64P40SHaftSWfJIpsplv1WT7wsx/FJ9Htyr2k1/sxp
	SPGTF1DXK8A9CMhNQ=
X-Received: by 2002:a05:6102:3314:b0:7cf:61e7:e789 with SMTP id
 ada2fe7eead31-7d7395e3237mr19492765137.24.1796060406529; Mon, 30 Nov 2026
 09:40:06 -0800 (PST)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1791023194.git.tjdqudcks0424@naver.com> <d7e10b50556ab3b79c7132018249f6f7c608411b.1791023194.git.tjdqudcks0424@naver.com>
 <asLNxHYQ/xQ6KaWy@hallyn.com> <CAHC9VhRMCfahvx89HjSoHfyKR27swLdt2HZuM1enmoi_gxRyRg@mail.gmail.com>
 <CAJ-EccMjtVkvM5bZzUKDAPcOAKZbd1Lc59oNrW0U8m=s+4R9eg@mail.gmail.com> <CAHC9VhSZVo-TMR7Z9xM=ECVB5xFZhdnHK-OHpE_i=1g4dhTfNw@mail.gmail.com>
In-Reply-To: <CAHC9VhSZVo-TMR7Z9xM=ECVB5xFZhdnHK-OHpE_i=1g4dhTfNw@mail.gmail.com>
From: Micah Morton <mortonm@chromium.org>
Date: Mon, 30 Nov 2026 09:39:54 -0800
X-Gm-Features: Aa3M54pUd_lcmrJsx9b0eNXQA1RJ1dPWTsTqrj-1_--vUmlydv9wxgM9s3ZN1qI
Message-ID: <CAJ-EccMqBPQatR1m_cKikB1K-b+XTLb75zGANFk6z+rzbp3Spw@mail.gmail.com>
Subject: Re: [PATCH 1/2] security: safesetid: use real GID for GID policy lookup
To: Paul Moore <paul@paul-moore.com>
Cc: "Serge E. Hallyn" <serge@hallyn.com>, tjdqudcks0424@naver.com, 
	linux-security-module@vger.kernel.org, James Morris <jmorris@namei.org>, 
	Thomas Cedeno <thomascedeno@google.com>, Shuah Khan <shuah@kernel.org>, 
	Christian Brauner <brauner@kernel.org>, linux-kselftest@vger.kernel.org, 
	linux-kernel@vger.kernel.org, security@kernel.org
Content-Type: text/plain; charset="UTF-8"

> I guess it's up to you Micah.  If you want an excuse to get current on
> merging patches and sending pull requests to Linus this would be a
> good one.  However, I also understand that it can be a non-trivial
> amount of work for one patch (which is why I made the offer).
>
> Let me know what you would like to do; both options are fine with me.
> If you need some help on the administrative side, e.g. sending stuff
> to Linus, let me know and I'll do my best to help you out.  If you
> would prefer me to include this in the LSM tree, please reply with an
> ACK tag so I can include that in the merge.

Thank you! Yes, let's include it through the LSM tree this time and if people
continue to poke around the SafeSetID code base and send patches I'll
resurrect my GitHub SafeSetID repo and start handling the pull requests myself.

Acked-by: Micah Morton <mortonm@chromium.org>

>
> Thanks!
>
> --
> paul-moore.com
