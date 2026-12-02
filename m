Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796251487;
	b=ZI8Kfc/NYVAopDBCBBdKlRnj0lOgCunvgf3UK8dIN9AJAySPn/kRC67bBOyhUBH3Qk/u
	 vCEoUoa/8jD1/jNw0Be4PQLsHf917thUavPrMR1iQ0eL2Oqrvsf00BsykBQOpWeSq6eKi
	 60/mKCaUpp9cvGHZwkRg1TrS0o0iv4vRB2dk8QbzfTUhQFR2pnr43x0p6DKdN/HQe0xx2
	 z5pIvbQ4V1AcRCMWumIXUtz5v4wbBlMalC5LgE6NyBLEsrRbD5WhVbPUKzVEVivRaUJxe
	 RXWuX4BfyCXaT4XUO0wiDau9JQaT9giRV0wNV3aHqaW6AHDUya24i6VgWJCPfgmYp+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796251487;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=+lVR0ONyu31aQMu0oyxe1KdWsCnTwLbjpkYZ3hXrA58=;
	b=IdawLIaYQKxXKTdXlNO51Uuu99MfFNAqhQiuMI9phD7mLR/0Kf4f6F7i8MG1vn3X7U+L
	 p99p/HHIJ6RKw6xJRww/OLrh08SqRE1+NlxMe4CqIhNyL3NyC/LZZlWSFn2J6oP0DsKn5
	 heWBJExWZpHWZLGXvbSuGoSbS9bIqnbDsKzFmRqnahiSea9Op6D+YytJw0Kh0uRpapbxx
	 0rP2BBG/T6F7NVBfESmcnNLdybB+6GULDderH8yMs+IvLf0yxFOrHd2YJRLOVM7E8Cwpp
	 mY5tPfa5bfaYep7skwp5i6lOtgliqi0NrxG+5JNcTNEKvxc2NwCUkCiHpmYzLeLw0Xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=jXmxMhXX;
	arc=none smtp.remote-ip=74.125.224.52
Received: from mail-yx1-f52.google.com (mail-yx1-f52.google.com [74.125.224.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84F59606A334
	for <linux-kselftest@vger.kernel.org>; Wed,  2 Dec 2026 22:44:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84F59606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=jXmxMhXX
Received: by mail-yx1-f52.google.com with SMTP id 956f58d0204a3-67c24619b19so3175730d50.2
        for <linux-kselftest@vger.kernel.org>; Wed, 02 Dec 2026 14:44:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796251487; x=1796856287; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+lVR0ONyu31aQMu0oyxe1KdWsCnTwLbjpkYZ3hXrA58=;
        b=jXmxMhXXetw8Ir5TAkiTXm54LoMKIdQma+uYMhtiGcyZ//DZdG+u6fDAlI2YN3S6Pu
         1GCo7/8Fs+5bdU0cHrzKH+tmVb77CVt8JvNyV+rN3O32zCFtYBp2/lz2CI5vEZMO3srI
         M45HoCuvdRbimOJ5NJCRsOVci2nndU37JPbZw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796251487; x=1796856287;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+lVR0ONyu31aQMu0oyxe1KdWsCnTwLbjpkYZ3hXrA58=;
        b=H9qdkVJDbSsADkY4MW2LNgFj0SnZg+6LOMSn1PnUeTZyK4+lbHfFlaOz8J7mqPzNld
         WuZ8pVU0EPTunHmOJZ3hAanm5wdXM/fP+3vrsq+bOyC6PBsOdziTUS4/ipDaWIO9kuTo
         p6DNjCIpSJQ8yCQlfFWn1SFDVOasvFUSyYJP9CbQRAXT3JHB6PKnwhWmv2N53b1yyQbQ
         iY82FQi3sOuDzoX3ybOv0XKCwSi/vo8AMS3bsIhtQTIcfdGTkrtA7TYyN4oeM/28PKHJ
         S6MbM/aI6Eaz7apK2d6UFY6Kr57N4czM9CTeOEGoMvqf+kFbaOdNuAfMz0IejMA0AZMr
         6s/w==
X-Forwarded-Encrypted: i=1; AL+hErG3vidFMNSX8WkW+bl2ntp+KbNzaCKalfJ1So/rl87VjWf+z56VpyGL+6du3ieMGlDlfIR3GEuazPB0wNl6ffI=@vger.kernel.org
X-Gm-Message-State: APuU4Z/GEe9rv1+ukHYaLdGGptbtT2kA06j5jkO17fmmq3xsMVe1sJcR
	nzLFR5vh1SWRWu3MSn/ttqV10vjWbS768Ew02pa/iErt4b7jVyS+cqH81qLh/x9tap4=
X-Gm-Gg: AZFdTZdFv/chxgj1GrTLckV2elyIkNqVk4cCzvjnPVeO7SB+IG/VLNPFxVpJ7w0TiUj
	OIdK75o8AdISIJ7rY3W378A14qNl4sEPCbXIfHRQr9fsS+/ryavKQy8qjPsxVvhphWMMUFnRx6S
	r1sLr1tAFRbN8+1YMuewzmVL+t0kcMU2XKzDelw9w1+upk2I6twPQ+a/43ELXiSEc8/Qtz9pZu4
	BfMWLYCIKmaYhinyXVqyzYAFCi512AwcOAbLRTp/ICztxFQqDRtNRBGUexK/QtieZqopyA7NTdl
	1Oi7b2SV45daYq3eSrZZhaqFurjJF8oLF9keXPHCL6jPJUQNcaV4q1htj5KrEgng7zrOV48hREe
	4NBZyFX6tGXq9S/mz8shfe2nx1Lpa/TeZeezC3rKO6bwRMIe2yfBWYhPGSqOUJCS854i74uDmDR
	w/PfRWEJKntIHuqltbUo/KAXKw9d2O2H37TNlqDUE+k3ArzaKhyyAO8ulFX+UEqlfTAZC2IMpkJ
	RMq7ETxEQSzY8bC343WqTAmRgjghjjrr8e2hbi9ibMV0zQX0Ws1ZL/sqbH6B86A6lOFUuh0A1ej
	o5GJHd/yhuc4UDO+6DlTHv474uYtb0t0TpoQCQyPv5C4kayfIZEiGhMRmyGkPFNmUjwwKKjY2VP
	vP78Qt1K72BihE7VyoHPVPH7qn3eBS6PCOOeWJdVshD5K8X04OWbYyidtyBN2hQyu9BmxRMV3z2
	IZpptfNbKD10+H23L3CORJMWGcjOfxnyRz+DHFoghMYy1dJgoILl62jDF+OOsESNg9P4WkpOU3v
	UndDlTGY0rgUUJkL1LmAsPBJxGv4Y3xCdptMpE6tKZe
X-Received: by 2002:a05:690e:1444:b0:67d:b0df:909b with SMTP id 956f58d0204a3-67df44101b2mr25748837d50.21.1796251486691;
        Wed, 02 Dec 2026 14:44:46 -0800 (PST)
Received: from [172.20.0.3] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67df30e4407sm19228261d50.0.2026.12.02.14.44.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 14:44:46 -0800 (PST)
Date: Wed, 02 Dec 2026 14:44:43 -0800
From: Chris Down <chris@chrisdown.name>
To: Pratyush Yadav <pratyush@kernel.org>
Cc: Pasha Tatashin <pasha.tatashin@soleen.com>,
	Mike Rapoport <rppt@kernel.org>, Shuah Khan <shuah@kernel.org>,
	Shuah Khan <skhan@linuxfoundation.org>, linux-kselftest@vger.kernel.org,
	kexec@lists.infradead.org, linux-kernel@vger.kernel.org,
	linux-api@vger.kernel.org
Subject: Re: [PATCH 2/2] selftests/liveupdate: Test ENOTTY for unknown ioctl
	numbers
In-Reply-To: <2vxzqzg0ufjh.fsf@kernel.org>
References: <cover.1796194107.git.chris@chrisdown.name>
	<77e3a5054b47829fd1ad103cef19fb57d93fd570.1796194107.git.chris@chrisdown.name>
	<2vxzqzg0ufjh.fsf@kernel.org>
Message-ID: <axCfW9x3EjBEqFqw@chrisdown.name>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

Hi Pratyush,

Pratyush Yadav writes:
>Why 0x3f and 0xff? I assume you use this because
>LIVEUPDATE_CMD_SESSION_BASE is 0x40, so you want to test for a command
>before and after the base. This makes sense for a session FD, but for
>/dev/liveupdate, LIVEUPDATE_CMD_BASE is 0x00, so both 0x3f and 0xff
>would test for the same condition, right?

Oh thank you, you're right. I'll fix that up for v2.

>Also, please give these numbers a name. Otherwise we will forget why
>these were used in the first place.

Will do :-)

Thanks!

Chris
