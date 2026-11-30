Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.151
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796000376;
	b=unRnr3s2Mf1Worew2gDeGDuhsYgTzj4fc1gxT/k6UsN8Z07LQ5tzuhVCP1cPDWav48WM
	 tk+bC0vFOyoDtpRc1KpXYzOmuTmTVCAFpfWrYzTFEixMAXLVYVjDNrwBG/giDkm51MYpe
	 /AW7dOcSmufLi7ZiN8PCIs1yEiDpAu7aMkW1lFv8BYjBqhJi/EXc+YsQt6hlGIDqgHtEh
	 87GjPGhI9O2qb7YVltUZJcoxXWKWfLhhd10NVP3rHCnep4B+uNWclcDaqZnhyBAHd8O/P
	 Gs5lLBPEl6U85c17OuEppqz11eYAfqgKd46EcCZXE9LGtHXeZ23mpEX04pqatZ1nBeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796000376;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=904W/bK+NLL+eyms3WN8p7DejYlySvrjCNuIeR/pxws=;
	b=BYnTRROJffQwFGN1laU4BhEZ4Y7boWznyi3hpuvzAmRiv9l+nIMOOXR4HyMZR0/xdzKi
	 S7BIdXrLAmN358nbAWp0eHdOCjtGn3MueP72z/VzRRmIV1TB8aoeOChgw6TcVT54MbraG
	 VmdNlgTLGZF2+Fs3+eNO+0HYUWqsozuF4vT88iD2d2kgWAab4brvGR8g0A/p1x03B7BD7
	 PApu4eJSMJ6UFP2Mr+K+ku8sctPvjMQZpUpMSf6r6pFqPkappCjDm8lI4p/033Wi7zWrh
	 uyxTtzDsLKxD6hhdzyKBirA+UFvXZ8k8FtGqr2o+AS+HPzO5rNjWgSL2uTe1jtHGUtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=HUeHvZIw;
	arc=none smtp.remote-ip=111.22.67.151
Received: from cmccmta8.chinamobile.com (cmccmta8.chinamobile.com [111.22.67.151])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6D91E606A31C;
	Mon, 30 Nov 2026 00:59:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D91E606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=HUeHvZIw
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=HUeHvZIwzJGqxOl2sZqgQ/HYcKZ/daLQreCvAua1J+0Vxg2HHdZl9xdf3nD0LYQvp6k0bsgE0V1VM
	 2v4WhLJPN0mungZnIvhKRUmx3xTcm2O8Rl4X1EMLMbykbjwTrWm3ZTcHl6ORkcT1USCDKt2H8F6wRs
	 TGCtldCX+IqcdPxM=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app02-12002 (RichMail) with SMTP id 2ee26b0cca6aadb-b063c;
	Mon, 30 Nov 2026 08:59:22 +0800 (CST)
X-RM-TRANSID:2ee26b0cca6aadb-b063c
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from home-ubuntu-251 (unknown[180.109.58.251])
	by rmsmtp-syy-appsvr01-12001 (RichMail) with SMTP id 2ee16b0cca68f9e-df305;
	Mon, 30 Nov 2026 08:59:22 +0800 (CST)
X-RM-TRANSID:2ee16b0cca68f9e-df305
From: Jingjing Xu <xujingjing@cmss.chinamobile.com>
To: netdev@vger.kernel.org
Cc: kuba@kernel.org,
	hangbin.liu@linux.dev,
	linux-kselftest@vger.kernel.org
Subject: Re: [PATCH net-next v2 0/3] selftests: net: fix receive metadata and failure reporting
Date: Mon, 30 Nov 2026 00:59:21 +0000
Message-ID: <179600032301.12.9494959881809314117.receive-selftests-queue@cmss.chinamobile.com>
In-Reply-To: <20261125064110.1396439-1-xujingjing@cmss.chinamobile.com>
References: <20261125064110.1396439-1-xujingjing@cmss.chinamobile.com>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit

Hi,

The contest check reports that this series conflicts with pending/net
patches in net-next-2026-11-25--09-00 at test_so_rcv.sh:66.

I checked that all three v2 patches apply in order to the net-next main
at 5eb53a1fbf80 (checked on 2026-11-30). Applying v1 first and then v2 reproduces
the same exit-constant hunk failure locally. Could v1 still be present
in the pending queue? I have not inspected the actual CI queue, so this
is only a possible explanation.

V2 replaces the original two-patch series:
https://lore.kernel.org/netdev/20261122154912.1272447-1-xujingjing@cmss.chinamobile.com/

Please use the three-patch v2 for the receive selftest fixes and coverage.

Thanks,
Jingjing


