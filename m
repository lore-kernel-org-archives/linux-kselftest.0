Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797864957;
	b=2sm2UVLO11d+sYBZr6ZKmnikBmx5SpT8sUABGOaB/xR1GDeC3BT1ofAVBYIfEkRbllzK
	 eH8Xlz2aFXViK6oE7qf2PpwliuRY37Y0eExViR0kK2hsvxIq2GeByEM5YQJAMAvSTGCWn
	 CFuCrRmDuExx0LhIuOQQtOEqZqz+KIeBOghwFWFlhpQwQmIzv/AXWJA8qcCBg15kcCokl
	 WBf1nmTABJA39sMy75r6M28P/HFQkRZrJ9VYfxhzxZ61bVm9xIUaV6dSIBCAlg0MPHZTc
	 U9npFzuiBaN0jV8wwuTb1qkALj79D9EpRzlO5KlBuQQD3SjxlzsFkkipLdRKD4IGYvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797864957;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=2FnoXdCs3h3SHtPNSZ/M75SoFiHb8PlVFgf9fkbO5ks=;
	b=yMk7v7TDikkvQK+Zub64sLEjMwkoi0xGNl4fwWGjn+CQA8O9IJYOLg8uWVqG2dkea32h
	 wr46KAKztp+rhObs6JuG84k6nh4Lj46PWH/iNjbdR/s1AV1QT+HaoPAhyBzOdRKvyJZYK
	 5gFg5lu1vvRwt05VbHQvDkeIHvkT3gPZhXDYh/1AHohMVz8o/b/UHn3w302NgllRjon4o
	 rxpb1Od7CdxkpaoU/KQCnds1jWxEIGLtMhjxX0NtgWjRFdZQEenNrrA9iPXsQZE07eum7
	 4F1wU8Z40jVP+e80eysV8gqtejQ8K+bhA+gn74BAxXZdKv8DE66cL6sIuBWGq1Lfulg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i2ZYNBig;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65750606A334
	for <linux-kselftest@vger.kernel.org>; Mon, 21 Dec 2026 14:55:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65750606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i2ZYNBig
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4ef5f92842eso1187583f8f.3
        for <linux-kselftest@vger.kernel.org>; Mon, 21 Dec 2026 06:55:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797864956; x=1798469756; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=2FnoXdCs3h3SHtPNSZ/M75SoFiHb8PlVFgf9fkbO5ks=;
        b=i2ZYNBigeU4TfsbYfY+rEbqpcjeAOnNvDXiuDbuBPBkOt2X/8QkoLCVzFOAgtw+Asu
         rddY0mJyLHhwX986nKJ6gj21/1VzPE61iXkAFN9VHG9p8963H3zFJKrTrpaqNok2kqkd
         sDwt2fcVjN3zgC2WE5PbCf1hNbjMNXOSbeOnGew6KTluoZPjqJ0DJqgLsysIJC9tRPll
         wY05RpuYYTSgj+Zt0KiDy8WfGcCf90Kr8gLd7RYIzfLMrCDTcA3b7BqpMU1OvfnHvte2
         qTn+GXFn0+xAHR+n7w5gamG+aBCtHEkvOdCVs9c1fvO0FR50xM5D9PpJcQuHbSU3QnhR
         qzXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797864956; x=1798469756;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=2FnoXdCs3h3SHtPNSZ/M75SoFiHb8PlVFgf9fkbO5ks=;
        b=cpR0/O89yRqnsgpMKjoTlCDOo9tbsXkwsLuDY4AupgLBHBbQbvKuT7jtebuRczw9pX
         JgbU28Q64gBEdpoUf68DOxPneRddKutees7cL8cyckFN6pnOS//faDo3SWD2UTSBAShL
         oNEwbpWOkgoiJnef19p4oGjFGLHhn7sYxFJxvAw3C4RPyH9bhUDC7nos6UXtP2gffFJA
         qpd69q2wwXUhqpMrh6764YNisLw/fwNOxMh04MlC13xbLqa926xF6NX0Pl0rnzeBifwB
         iDefqrth8hVapXWzkTLfMXVGcvWmKfH24PVqxGTHTqunTByPS1wO6rHK3wVmMdc9dyEe
         ymrw==
X-Forwarded-Encrypted: i=1; AL+hErEP1BqLAihLR4kjEs6AfVkditZjDay6iH7QS7WWwEy/8uGK39BCggkIaVMvuuWYyDVsJulJ/ohF5YtHaMXk4S4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFXFXfqbh+YWGShKtaWg0ro4KwTdpYa62ZAd5sN/+VxHOLDCrp3
	NqX526UJirh4pFufNkATc17hELs4Kapzp479Imomg2Kk47WF/kNuckje
X-Gm-Gg: AZFdTZeZcPh0tCg9iKVxhHl36VKScuKVfUaazfRXTgJ2KC1oGQZQj2Ehutcb+H01zxP
	GbcEBKvcTji5op2klkzf1WeZDU2c/7emC4mBRInZ4wsMJj1T89G97PY51J1VP0FjLlgojRwCeoo
	paI5Yh/yV5MFB7aOn+eWr5EPJ8tYxFrCo3i0Pz5L7D3VD9P9rV6pvktezDhti0T5q3cnaUoGjad
	4M/V/jLtLSaPyZXdJiL6eTIgJ4g0gGcjTT+fveK8YDUYssZ0NaBa8pUa7rj/9DaPQd8vOy49e/y
	vqkCZBMXighMdI3syyVynocmP20VnNfPQykFcBYqj681j/8xxq4A+WmL24dG2wx+BHmb6aWB9gi
	qzBSyYx7IC/tLzhmDxDt9XQ6gvEkVgTfD/bTouuxJ6z7k8o5kqRAzZOBLkS24UJPqR2ShODD3LQ
	xWKRNIpThTuXaJZHFlveBlLYug5Vz2P+NmzralYEAhFcizFeY6uHhvekRW+I+8R8UU9vDyg6iHs
	JMzCyfJ3pxzXcMQHcZeIin4+RbVdb2Bf9lY1dFtnbPv5WhVuNshqmqLNqgSU7qNEXW1CY4LUux7
	c/9FcWRXNOUr5NaFwe9z6sZqO3FYbwgvVHbhsNjkRni3OFgycFjeObnscNzD52mbCW85Le0sVOw
	=
X-Received: by 2002:adf:e907:0:b0:4ed:781b:6596 with SMTP id ffacd0b85a97d-4eef68eef44mr9631706f8f.34.1797864955661;
        Mon, 21 Dec 2026 06:55:55 -0800 (PST)
Received: from localhost (ip87-106-108-193.pbiaas.com. [87.106.108.193])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff14707a8sm4362748f8f.41.2026.12.21.06.55.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 06:55:55 -0800 (PST)
Date: Mon, 21 Dec 2026 15:55:54 +0100
From: =?iso-8859-1?Q?G=FCnther?= Noack <gnoack3000@gmail.com>
To: =?iso-8859-1?Q?Micka=EBl_Sala=FCn?= <mic@digikod.net>
Cc: =?iso-8859-1?Q?G=FCnther?= Noack <gnoack@google.com>,
	Shuah Khan <shuah@kernel.org>,
	linux-security-module@vger.kernel.org,
	linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 24/27] selftests/landlock: Use ASSERT for syscall
 failures before errno checks
Message-ID: <20261221.fa67df1ec4d0@gnoack.org>
References: <20261104-selftests-refactor-v2-0-c52f23f7ce33@gmail.com>
 <20261104-selftests-refactor-v2-24-c52f23f7ce33@gmail.com>
 <20261204.saph4sah8EiT@digikod.net>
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
In-Reply-To: <20261204.saph4sah8EiT@digikod.net>

On Fri, Dec 04, 2026 at 06:07:56PM +0100, Mickaël Salaün wrote:
> On Wed, Nov 04, 2026 at 10:09:10PM +0100, Günther Noack wrote:
> > @@ -414,11 +414,11 @@ TEST_F(audit, trace)
> >  	ASSERT_EQ(1, read(pipe_child[0], &buf_parent, 1));
> >  
> >  	/* The child should not be traced by the parent. */
> > -	EXPECT_EQ(-1, ptrace(PTRACE_DETACH, child, NULL, 0));
> > +	ASSERT_EQ(-1, ptrace(PTRACE_DETACH, child, NULL, 0));
> >  	EXPECT_EQ(ESRCH, errno);
> >  
> >  	/* Tests PTRACE_ATTACH on the child. */
> > -	EXPECT_EQ(-1, ptrace(PTRACE_ATTACH, child, NULL, 0));
> > +	ASSERT_EQ(-1, ptrace(PTRACE_ATTACH, child, NULL, 0));
> 
> I agree with Sashiko here: if PTRACE_ATTACH succeeds when it shouldn't,
> we still need to wait for the stop and detach. Could you leave both
> checks as EXPECT and only check EPERM if the attach failed?

Done, OK.

Slightly longer now, but understandable.

In one case, in the audit.trace test, I also added proper teardown.


> The same applies to the namespace tests. If clone3() creates a child,
> wait for it even if we expected a denial. If setns() succeeds in the
> cross-process test, we still need to release the child and wait for it.
> Only check errno if the syscall failed.

Done.

I'll also rephrase the commit message slightly for these cases.

–Günther
