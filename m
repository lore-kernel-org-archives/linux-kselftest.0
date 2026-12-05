Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=160.80.4.32
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796441458;
	b=zrMlaIA5nSKIbI28/NypbVNUBFpvZkUlV9qwAxTn+ClaqR5Q/uNS3PoCeIAL9EoOFNlX
	 HwiEUZQAt+c3rMQV+WKJwjLSdRmJIfiIlnHRIkHo8gxU/fJN3Kj6cPbYI7gcVnjSn6JWB
	 mTBkluTdbVPKDSHtFLKeu0hVTmiw91Ua9c7WX6qn1ec6BenhKdx6zE4SUhatO0AxO6p0A
	 O5/jH9KRmKyI1uwsKqKKJaMpkaI0T1p6rIrU4TnmtbjWPGi38lT3ABYXbkPlSVmuMkdWd
	 UcqtbXhjR555SYV01kvIxo8Zsh3jITMDGoIJI1ZCXpPMmlMxHb+hCrTmwKh3pJfNtmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796441458;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:Date:
	 From:To:Cc:Subject:Message-Id:In-Reply-To:References:X-Mailer:
	 Mime-Version:Content-Type:Content-Transfer-Encoding:X-Virus-Scanned:
	 X-Virus-Status;
	bh=SBwITc31Dy1oYLkMiEpeoKw7ZmLqrDlsgTLJ/zelD6g=;
	b=tXr/80Yt1PThP6Q+lNSp4HvWjgfVDGsqN20FGuRt9tXeY+gy8kRclYAVatssYeYRsrbW
	 +ghbkJbomMvNrM1PbOXC8DjCa09MzLt+WfQkgjqEmH4HqVjc3uJOcDZmGjgfWSgoDwN/2
	 fcwh/aEYOBANVMUOtYYv+yNU+5JYOxzzw/YI2V67IVYn2dBxyRYpMLqWCRs5tRhFoQcUz
	 nCtBCawZn/lZcWhlTs3GQ/Iwk/TAr4SSCeu8/4urzMpud89nYVOuc8TQ+7E76Q144G7e7
	 Es+O5x4fnFzYDcthc2uFMbBXH8WOsmULb5P63ISfX4oEcjaKcuKUF7qDeTCbx2lCfzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=uniroma2.it;
	spf=pass smtp.mailfrom=uniroma2.it;
	dkim=pass header.d=uniroma2.it header.i=@uniroma2.it header.a=ed25519-sha256 header.s=ed201904 header.b=ADghqUug;
	dkim=pass header.d=uniroma2.it header.i=@uniroma2.it header.a=rsa-sha256 header.s=rsa201904 header.b="ERvEaT/O";
	arc=none smtp.remote-ip=160.80.4.32
Received: from smtp.uniroma2.it (smtp.uniroma2.it [160.80.4.32])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2C88D606A32F;
	Sat,  5 Dec 2026 03:30:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C88D606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=uniroma2.it
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=uniroma2.it
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass header.d=uniroma2.it header.i=@uniroma2.it header.a=ed25519-sha256 header.s=ed201904 header.b=ADghqUug;
	dkim=pass (2048-bit key) header.d=uniroma2.it header.i=@uniroma2.it header.a=rsa-sha256 header.s=rsa201904 header.b=ERvEaT/O
Received: from smtpauth-2019-1.uniroma2.it (smtpauth-2019-1.uniroma2.it [160.80.5.46])
	by smtp-2015.uniroma2.it (8.14.4/8.14.4/Debian-8) with ESMTP id 6B53UUNi009102;
	Sat, 5 Dec 2026 04:30:35 +0100
Received: from lubuntu-18.04 (unknown [160.80.103.126])
	by smtpauth-2019-1.uniroma2.it (Postfix) with ESMTPSA id 5F5401206DD;
	Sat,  5 Dec 2026 04:30:26 +0100 (CET)
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=uniroma2.it;
	s=ed201904; t=1796441426; h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=SBwITc31Dy1oYLkMiEpeoKw7ZmLqrDlsgTLJ/zelD6g=;
	b=ADghqUugp29JWew/T2KtLEC2tMEZDA7ep0WfhKa2tcm4nYSlBmDM2/dXXPzg4a8Ct0pyAT
	AqI/hDAgJ6O07KAg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=uniroma2.it; s=rsa201904;
	t=1796441426; h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=SBwITc31Dy1oYLkMiEpeoKw7ZmLqrDlsgTLJ/zelD6g=;
	b=ERvEaT/O7NFsLxQlWnm3DCvOS4hmCFmjFka0RFfhTluot4NgsgI2R4uNZSwvxm6xCDIEVy
	xZvno+PCjoNGZkHKuZHUUH0oFZKOC9tsYZsqLz6bjZTawsGwwvb6UWAz6ncJY/NfKSX9Fk
	kGRuGCs9ffloO9VrgCFNm8XJqFMbo1HJgH/VKgpaYo8+6E30+xwop6NbN/fSpAOS9uIcXu
	W5A1pvBumfOSz7GQ+6jd1BHBPtmvWsfuQ1wp3ApIHCOObDiOygE+fWT3+wW/bviB+he+6v
	DIKMx1WhbPYems3cVHiXfQY5QCki+uMj6My7IST8aFy+QCCuLlZ8v2zI+TBVYQ==
Date: Sat, 5 Dec 2026 04:30:26 +0100
From: Andrea Mayer <andrea.mayer@uniroma2.it>
To: Hangbin Liu <hangbin.liu@linux.dev>
Cc: "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet
 <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni
 <pabeni@redhat.com>, Simon Horman <horms@kernel.org>,
        Shuah Khan
 <shuah@kernel.org>, netdev@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org,
        Hangbin Liu <liuhangbin@kylinos.cn>,
        Stefano Salsano <stefano.salsano@uniroma2.it>,
        Andrea Mayer
 <andrea@common-net.org>,
        Andrea Mayer <andrea.mayer@uniroma2.it>
Subject: Re: [PATCH net-next v6 4/6] selftests: seg6: explicit cleanup for
 SRv6 End PSP test
Message-Id: <20261205043026.f99e26627de3ef2cb70a847d@uniroma2.it>
In-Reply-To: <20261202-srv6_flavors_endx-v6-4-4e50b828e702@kylinos.cn>
References: <20261202-srv6_flavors_endx-v6-0-4e50b828e702@kylinos.cn>
 <20261202-srv6_flavors_endx-v6-4-4e50b828e702@kylinos.cn>
X-Mailer: Sylpheed 3.5.1 (GTK+ 2.24.32; x86_64-pc-linux-gnu)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Virus-Scanned: clamav-milter 0.100.0 at smtp-2015
X-Virus-Status: Clean

On Wed, 02 Dec 2026 16:46:30 +0800
Hangbin Liu <hangbin.liu@linux.dev> wrote:

> From: Hangbin Liu <liuhangbin@kylinos.cn>
>
> The End PSP tests install policy and localsid state but rely on the
> global namespace teardown to remove it. That leaves flavor-specific
> state behind once more tests share this script.
>
> Use the defer helper to remove the configurations installed for the
> PSP tests:
>
>   * cafe::1, cafe::1:e9, cafe::2, cafe::2:e9 routes and proxy neighs
>     on rt1, rt2, and the cafe::1:e9, cafe::2:e9 addresses on the
>     hosts' loopback
>   * fcbb:0:x0e9::/48 End next-csid,psp policies on rt 1,2,3,4
>   * fcff:x::0ef1 End psp policies on rt 1,2,4
>
> After the change, we can wrap the whole end test with test_end_flv()
> and run it separately.
>
> Signed-off-by: Hangbin Liu <liuhangbin@kylinos.cn>
> [snip]

Reviewed-by: Andrea Mayer <andrea.mayer@uniroma2.it>

Thanks,
Andrea
