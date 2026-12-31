Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798714647;
	b=AQW81x6aEuAY8qRZoR+8ly+NES91DAvobo7pin3AW5iU4Pf5TSBW+v5qwO68MQ/UUlBx
	 9GIzgxISSWAAtJ08Ixv/Yi1fOmDRNWFujGixfXjWnu6O3C+UYwy+/Z2O4trX1zIAfYZmu
	 sxfhhfDVEHMQBWZOw/3xHwfAlqO3riIKvw0ud3jQ6Yp/fXKxNMOgQWrTCI/ZdDeJ/HS4S
	 qSqLIgngsI9FS4uLjdosPlCZ/KJdomHm3J+vuC72k711sEURxAQtLCDLNjR4RamaUncBD
	 LpeI/Xfu8CfSmx2kTgl0lf/BCDlqxc2n2Ka+MLCuuMnSqdzczxdgb3zObvFKOI7uTGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798714647;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=8z6Tprvvkgy0Uny22wCHq7llm2xlI5jWkbZKFb8KzmM=;
	b=bru5O3uLjS+zmVWw4m2jybwWPOZh3Da9IhGraH9YWh2zjNwOpnvvy8hbv2vOZpOieDf1
	 YcaW6gx2sd/71dEbSOjlJs1Y2n64Y7tgQR8jR0xlStuUE9dAR3HmqCHSQjhXsisDbcim3
	 Lh9+RYSnlZbAvcPaRh+6FWHflzGS7IGYZ5O9WaTeiUHCJ3ElWF0gKXMMlVHOFWa6v0bry
	 C3EZemSP7TqiPyc3q4CXDJxS475ekOPRGAajYugmqPV3v2mzcATaxX05KpRtVySi7ZPX8
	 uR62CgbP6uNbLE0Dy47iDYNZdH2JAHRzhiaYh//puo6c/cGHbKXDn2qNA1dGVo3tWhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xDGprtcM;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BCF3606A31F
	for <linux-kselftest@vger.kernel.org>; Thu, 31 Dec 2026 10:57:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1BCF3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xDGprtcM
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38ab327ff1bso5060069eec.0
        for <linux-kselftest@vger.kernel.org>; Thu, 31 Dec 2026 02:57:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798714646; x=1799319446; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8z6Tprvvkgy0Uny22wCHq7llm2xlI5jWkbZKFb8KzmM=;
        b=xDGprtcMOXxwVjelC3pDjRI8JI+8MR5YNUynY1qKlOfWy22gIraF2YK4PGP3vKhoIk
         hCRyCyFTSsdTu4bN6jD1Jl515QkwNoonD9ACMeQnid78QaTyMPXpZCPtaJzcP2QCxMtu
         rIjY1nTSfzMrijvM7XYaCQUjEbseRXHlwym1oX240S4VGDBBnCBIBg6m7DJirmnJNJl/
         mYnahO7j7EmXf0k6KRxGl9py73kTVlbm1GORqovPrTydmuIoYNyCQRhblOcY0vfVwoce
         ksdpA8PchpWjGEMmukFX9QvqbMsnQSZX+oc4xpUTmxLnN+ZX5FwZsRV6g6I5BbaCZ39h
         5ZUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798714646; x=1799319446;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8z6Tprvvkgy0Uny22wCHq7llm2xlI5jWkbZKFb8KzmM=;
        b=pi4XA1cvWoIrPD4AJTHxtFhsJPOamaDNi0FWVrLT2fnneN78FfuQvFiFFwhuOecvpb
         bBIMgR1mESLOAmJPaiGUnh3TYE++lCFz83d4P+fkE8EG+E0HRol6u6bAJJNZnuvzngb6
         yRkSdM3oNxIamdb3BYWVVgLpRqnL4yoxK/Lt3pw5tnXzhYPr4S+3lWIfS8PTAgnHmr3D
         aAnPzNmUxSN4LTDf0qAfpHHTlVloWIwFfwWggCrtWcaBQLYLz4H1DXRt4AuVdNX7vTJP
         z5YCAaOGj8PkZRJ4pFlRdBDcOTBXb5gLljYwZr+DhFgrP3pfpE8yMGYmZy2NkLvzvB2s
         IVXQ==
X-Forwarded-Encrypted: i=1; AL+hErE5Z26jY7r3xxG3FXeqK59qwgK+EyZ13Msxlxk2HcybaWGn78PhFQckOjNt7NotTCCjVJ/nVWfOU04Wg2fWzPY=@vger.kernel.org
X-Gm-Message-State: AB4q+uG6P1iQ+qXmsHpWOqE/Fnuq+CInIahRvq8c2SBJuv/dA93AenNX
	jl/DxZ2s5NdsLoJ2pv3gBuYRAVpIevTmPdqBq7eHjQJoGoyZXHwXVt+6
X-Gm-Gg: AZFdTZdHu2GYwJUimMHt2oq9CjdO0nD5zEPnvbBLEyuKcnHpr5YhJzco27pOfa/16od
	HDtNM8NSUhWNcyCSbpULH3zE0F+c/cIRdsONhY+Wh0CwyUtL2xdN6yhIjyVr16aoYK3dmLeYW0f
	XHp5tuMD8DZY3QMufyKVSC3NMd9yOm7EIg9f5ROJ8WDgdjQQmujvjAmYXIuv1y1LIiBXQof3ioC
	BPbHFVIUx4QSZJsoOSOxFW3BWa9ERtZEDALICkKcz9pvqYQMPCfbl0M5HukqiQ8qMXuq4M63uF/
	BjJw7isYhj/dQjlHGrn6uFWu+GOK6cW0Gm/v0GdzIHoz3AtnXsoCnuFOT0Y2vmEziY17dt0PtG/
	YrQUqMrBiSseiv2RvJ/JH8CO72BIXb4QtQAo8qWVbrKZal7RUGZQ75PCrBIf48NyY80mU7h5Gla
	EO9vES9NFjxHV0hOvgG5gUdeHaS5bOXKp1AKTuRPAVnmcWDtwBajqHn1UNVmQr2Mcw4nJZ8SVp5
	ItTwDGkBmftZI44aYrnyMKinNytCUhi0wW7/OpkMXuCyVi6c78JDX9FHUs3A5eWrJTVa2p3xNoZ
	zuVT9VheWhpIEVZ66WJClvoZ0tz3LwNQ2QwEaa0OyXhjV402uC94GR1jqxHiFz4V
X-Received: by 2002:a05:7301:648a:b0:38d:1102:50e9 with SMTP id 5a478bee46e88-38d11028d27mr27168942eec.8.1798714646147;
        Thu, 31 Dec 2026 02:57:26 -0800 (PST)
Received: from vineet-kernel.. ([115.242.144.166])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d065532a6sm76344593eec.25.2026.12.31.02.57.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 02:57:25 -0800 (PST)
From: Vineet Thakran <vineet789thakran@gmail.com>
To: Ido Schimmel <idosch@nvidia.com>
Cc: netdev@vger.kernel.org,
	davem@davemloft.net,
	kuba@kernel.org,
	pabeni@redhat.com,
	edumazet@kernel.org,
	willemb@google.com,
	horms@kernel.org,
	dsahern@kernel.org,
	petrm@nvidia.com,
	shuah@kernel.org,
	linux-kselftest@vger.kernel.org,
	dev.kurt@vandijck-laurijssen.be,
	Vineet Thakran <vineet789thakran@gmail.com>
Subject: Re: [PATCH net] selftests: rtnetlink: Fix address proto test with new iproute2
Date: Thu, 31 Dec 2026 10:47:43 +0000
Message-ID: <20261231104743.337746-1-vineet789thakran@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261229104403.734220-1-idosch@nvidia.com>
References: <20261229104403.734220-1-idosch@nvidia.com>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Tue, Dec 29, 2026 at 12:44:03PM +0200, Ido Schimmel wrote:
> This is no longer the case since iproute2 commit 1df57655998f ("ip
> address: proto filters rejects items without proto"), resulting in test
> failures.

Ran kci_test_address_proto with and without this patch in arm64 QEMU
(net at 32e1a4804):

  iproute2                      without patch     with patch
  3fd60a38~1 (parent)           PASS              PASS
  3fd60a38 (the filter change)  FAIL (v4 and v6)  PASS
  v7.4.0                        FAIL (v4 and v6)  PASS
  6.1.0                         SKIP, too old     SKIP, too old

It also passes with v7.4.0 and net.ipv4.conf.all.promote_secondaries=1.

A small nit: 1df57655998f is the commit in iproute2-next. In iproute2.git
and v7.4.0 the same change is 3fd60a38604a, so you may want to cite that
one. Not worth a respin by itself.

Not covered: the other tests in rtnetlink.sh, and other architectures.

Reviewed-by: Vineet Thakran <vineet789thakran@gmail.com>
Tested-by: Vineet Thakran <vineet789thakran@gmail.com>

Thanks,
Vineet
