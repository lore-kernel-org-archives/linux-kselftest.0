Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797959810;
	b=gN8eLZN5B7F46w7a77fXC7VliQ+NrqmjhfxquqKFnB/20QnkAevzULegVcw+6Gua46sU
	 5sdWAwG2C+E3EYugH2xU61+8Jajth2orpr1+jL/0B1kfmNNyMm89VR4g4r/9x7R8GMoy+
	 Z/mlB7+ZXUDgIgq4JwvfvA3UaOpQBUmWgLMVhPc7nRSw5VkRyGkBxhr0O0HOCFMuisKQn
	 hBIJSSci+poRGjSV2EPVEf9+P8tJwCSzQq6xp/U9TYdNMrriCZIJddRQNFysiIWEtP+z9
	 6pdESj8HYnxNJM5vA+63NVyj0OrzaVYX8hBm92QqlDhE9aBZ+N5avqW4z1wU1TpYb+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797959810;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=aMo7/trgsT8GbOPiBvgE+PcUfF3HJU3KP7sPpngzr3Q=;
	b=xCIaKjiYIQ/x+dqzf9diDJ2Z6QibObjdByKGJC7fYPNCe8pmFpPdHJTUYnzHPCyUfccb
	 qzOMIv2Kvw0IEoTOwACtpYNRXtZjx4wKg9ZOQ13/NVC7ZUHgMNKGra0Gl//fOP/fr8wAV
	 y2PxT0jUW9WGVuuehq+V5fVapDTOeOtQ0W+HGpk4C1NYZ/3J+yB+ToisNMT6jS/4e4aao
	 D2pGF4wdwPwM2DVpm0b4/wDgU4stnrzaSq8Nrq0EyXcEGSfhlkq4ddTJSLdnYJtcdKT90
	 973LBEzDLTTyIqu9vTf9aEH7FnwKr5mVMNFNTS0mftVYsD1P8Zabe+t2+nCxBXuu5PA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M9j8pSqI;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30930606A338
	for <linux-kselftest@vger.kernel.org>; Tue, 22 Dec 2026 17:16:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30930606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M9j8pSqI
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bd92ae9808so8922925e9.0
        for <linux-kselftest@vger.kernel.org>; Tue, 22 Dec 2026 09:16:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797959808; x=1798564608; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=aMo7/trgsT8GbOPiBvgE+PcUfF3HJU3KP7sPpngzr3Q=;
        b=M9j8pSqIPybVVeeILASjHn1cKDG1gLH28fY+jrcpcQo0qQBTOBTmWNxDbs15yadwNT
         wBSZN/7F/uuCRvtUu2EPYCNHMiv8jJZyV0QccjzwDxF9eStFhf5HloHTu3OEAeq12Lnd
         bG31BWdN49/3wVYk6uCmao1pmfqtuBuQpFO1ZSzodgXRH24Yt5HMX4g9peuQDCthb0sc
         o7Sk/LpKkljJ+WN55qySNSI0h4jSnfYbxbA2wHYyglWRV4mc0q6kPLLPi53Ks+W+g+IS
         kwoD8Z2y77OvKYnSyTuSfRcI86LfNkD2Lq1UTxEdw7D6OiYH4ZEdXt8frgvWFlCx2slB
         v2Cw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797959808; x=1798564608;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=aMo7/trgsT8GbOPiBvgE+PcUfF3HJU3KP7sPpngzr3Q=;
        b=n2ld3XiWi+FRsocJIhArT8ZwEJNB+Drqth33YfwkADjEgnqyOuBV9QPqVIS/iVMM+C
         pddUO7zvggXJwA6OZ7oIh0RgXhZ0y4vMERvGslTuyAXFvG+aUYRtnN/vSVqYBVmlQrm/
         /mn9Aa37skPV3Xgl3bymEbdejRH2kUp6N7BsouUqtzUcjIhtULVEhO+5TG2JMG6/r5tV
         4GXlVFH/UuxX/trNTAb3KlMb29Gn0E9T/SG9JNV2BaQX1XRQHCoQD//DzYuOeLly4ceJ
         AQDpcqY+vXnfZbO+WnqtJsY7w38QXum6x1i6xHk46ScRvYugHxFttLyAMgA2OebZDQfs
         eELg==
X-Forwarded-Encrypted: i=1; AL+hErG7xrrON/5kwDI42QAMa1yhqqqCEGUFE4YEx4CMenjlACalJmWzQ1q6dNFx3rwP7L0QI7M2Sofx6S7WDer2N40=@vger.kernel.org
X-Gm-Message-State: AB4q+uH6EhplAMJ+onTBJPFvTC8sYFvagaskzVz0DCAQfMif6VIrBS5Z
	xElSuKI/IuMCBXhuvEEHMeoQgBbf7ZFZufPjI9qler52jNUJYj7NZvEUBpr/PjSB
X-Gm-Gg: AZFdTZexm7pquojBeP0kCeZ9HgglP+1ZyPBwkxkPzUcfUNnOBf0TK1WxBZBfDR3UINN
	DBUkSH9nNfdFI2P0urj9TeGA6YrKBgU8a/s4vE9IjkFAFEqzg3HKwxTh4TbUHrlzQmj7dwI2zVM
	wqvxk8KQdSPIOi4GWjBZl+Hryr+tVBLnYSA3cALcqOVXSpfWDTFjrOE8IwO1iZ5f9VlucMrzdSl
	G4sq0cr/BoGGM8cQykTTKtfIAMsJSzU9UPh/utq83UkOyh4jp78AatzgdnimT39gVMlanQBLhq+
	dU5zSJrCy3XkGhO1l0iOaYgyuyEXGNirdMn2/5ttRIvD8aqQrtHajmqjIprzgzAKkXx8stQ/4n6
	AkxXdLi4ql/1142Rje9n7BXY0CQNJiQjhM1UbFBV/AxInU8qNj2sS8H2yG/Z4y075qkIcA8603g
	w+0AjarJ0/nrZUUkLE8+F9ETjFcG2ZW3wTqI75kpRXoF6MmU/SYmIpq9TNyZWmkRing7KO1PmaX
	tUqdr/sGaIQ6IiuuxN3disEV6WfPoWzV/dduOcveSvgWZjju7KrSFIcxpcuugfbYwEd7Hiv+MmQ
	QzEIalOz6BZ6MojIwbANmxi8Vq3eruYknXz6WW2FzKMGEXRZRNE7ZuSVndGJiJWcR6ZLaDUGWNE
	=
X-Received: by 2002:a05:600c:4ecc:b0:4bd:b9c9:557 with SMTP id 5b1f17b1804b1-4bdcf8d71damr56231725e9.23.1797959808360;
        Tue, 22 Dec 2026 09:16:48 -0800 (PST)
Received: from localhost (ip87-106-108-193.pbiaas.com. [87.106.108.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f74adsm300639805e9.14.2026.12.22.09.16.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 09:16:48 -0800 (PST)
Date: Tue, 22 Dec 2026 18:16:46 +0100
From: =?iso-8859-1?Q?G=FCnther?= Noack <gnoack3000@gmail.com>
To: =?iso-8859-1?Q?Micka=EBl_Sala=FCn?= <mic@digikod.net>
Cc: =?iso-8859-1?Q?G=FCnther?= Noack <gnoack@google.com>,
	Shuah Khan <shuah@kernel.org>,
	linux-security-module@vger.kernel.org,
	linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 26/27] selftests/landlock: Use EXPECT for closing FDs
 and stopping threads
Message-ID: <20261222.ab2965209a8b@gnoack.org>
References: <20261104-selftests-refactor-v2-0-c52f23f7ce33@gmail.com>
 <20261104-selftests-refactor-v2-26-c52f23f7ce33@gmail.com>
 <20261204.iJah2viiboov@digikod.net>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261204.iJah2viiboov@digikod.net>

On Fri, Dec 04, 2026 at 06:08:14PM +0100, Mickaël Salaün wrote:
> On Wed, Nov 04, 2026 at 10:09:12PM +0100, Günther Noack wrote:
> > diff --git a/tools/testing/selftests/landlock/tsync_test.c b/tools/testing/selftests/landlock/tsync_test.c
> > index 2b53596c986e..aff973ba4735 100644
> > --- a/tools/testing/selftests/landlock/tsync_test.c
> > +++ b/tools/testing/selftests/landlock/tsync_test.c
> > @@ -152,10 +152,10 @@ TEST_F(multi_threaded, restrict)
> >  	EXPECT_EQ(variant->expected_no_new_privs,
> >  		  prctl(PR_GET_NO_NEW_PRIVS, 0, 0, 0, 0));
> >  
> > -	ASSERT_EQ(0, pthread_cancel(t1));
> > -	ASSERT_EQ(0, pthread_cancel(t2));
> > -	ASSERT_EQ(0, pthread_join(t1, NULL));
> > -	ASSERT_EQ(0, pthread_join(t2, NULL));
> > +	EXPECT_EQ(0, pthread_cancel(t1));
> > +	EXPECT_EQ(0, pthread_cancel(t2));
> > +	EXPECT_EQ(0, pthread_join(t1, NULL));
> > +	EXPECT_EQ(0, pthread_join(t2, NULL));
> 
> Could you leave the ASSERTs here? If cancellation fails, the join can
> wait forever. If the join fails, we can't safely check the no_new_privs
> value written by the worker.

OK, undoing that for the cases in tsync_test.c (which all use
phtread_cancel()).

–Günther
