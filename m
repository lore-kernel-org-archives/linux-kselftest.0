Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797419389;
	b=BOcHHP3tdcnro8qtPWEPZB9h5BnLJ2J2PNLo+zZMmPB5k3D/lei8vcx6TmSzU9t9g8N/
	 5FDFbwR6j0kFwjufM9UhVn8jcIXp+lTqXxEgfszf5EzaHOQFAte7f3PvmKIKiXtDjsXao
	 A1zS7q9bF98i0lx40134Dt+H+QzsCrter/WDZqQHqKptSBEvztKB4VCDnrz9MAb8E8EHq
	 nf4jmNBWpPcQVa5b5zBz2huI0ceTVPRXWUMPZcDNy6qKDZAos6fXnRwHPJKaYBBLNnwcJ
	 5tWmn0VEt7a2JUZJGfLlWErp9M/xPhAReHIKbqnZLmBRZEyiFKZhRZOrT6SL4R4CPcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797419389;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:In-Reply-To:References:Date:Message-ID:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=ohb72nDNwwJJJcN0TGWOf5yjyI2dMjD3tWF+4FUXLHU=;
	b=byRoXV9zmGF13GeGXQI0esWM4Ev6FmfrHBGfLNVhAQPbYDOKG8/TB06NeCSshU6LhA3+
	 kKObbjeaE1PRaq14QMp7HH0jTmXbhsM+klAAkSQyRB8RVOSvVjOvNrwl5S6tjgkwojrVj
	 JZAy+EPPjcILlkGSBX5NYx2N9tY4zFVO4mUZKjZyIE6TOZtM/y+Ipec+hT3foR0Mc2vCB
	 fRiNJk1TcrQ2JdEGfWSjMxwJWohHANxAcu4ahFGjv69eteze8eTkJcRUcyiBRzUPJX87X
	 AuEvPv9WEI+R8ydpuh97DZT6Hkqu+JiwV8uwsXQaY3+Ts++hhwvdIgvWmFEbkn+D9sg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=D2WQAkG9;
	arc=none smtp.remote-ip=111.22.67.139
Received: from cmccmta6.chinamobile.com (cmccmta6.chinamobile.com [111.22.67.139])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6A7D6606A31F;
	Wed, 16 Dec 2026 11:09:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A7D6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=D2WQAkG9
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=D2WQAkG9EIxsF6hS5wrVk9xmMQUHiaarFdTHEFMBoyc/kY1BtNeKZPOnRgumRPTcXFMLWvZc4BHlS
	 b1jjHFKZyx/Y82iqo2KzkmYBQhcT7N64+hmXSAAKi0yrpG5qQxd5320GuKwxp3w160K5/bSV3xCVck
	 KFbIyxIDTn5mAEFE=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app05-12005 (RichMail) with SMTP id 2ee56b227170648-0e241;
	Wed, 16 Dec 2026 19:09:43 +0800 (CST)
X-RM-TRANSID:2ee56b227170648-0e241
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from [198.18.0.51] (unknown[223.108.79.101])
	by rmsmtp-syy-appsvr09-12009 (RichMail) with SMTP id 2ee96b227174556-87c16;
	Wed, 16 Dec 2026 19:09:43 +0800 (CST)
X-RM-TRANSID:2ee96b227174556-87c16
From: Xia Yan <yanxia@cmss.chinamobile.com>
To: Maxime Chevallier <maxime.chevallier@bootlin.com>
Cc: andrew@lunn.ch, kuba@kernel.org, davem@davemloft.net, edumazet@kernel.org,
 willemb@google.com, pabeni@redhat.com, horms@kernel.org,
 linux@armlinux.org.uk, skhan@linuxfoundation.org, bobbyeshleman@meta.com,
 sdf@fomichev.me, leitao@debian.org, matttbe@kernel.org,
 thomas.petazzoni@bootlin.com, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org,
 yana06070@163.com
Subject: Re: [PATCH RESEND net v2] selftests: drv-net: pause: ensure the link
 partner sees the link when probed
In-Reply-To: <20261216090829.584729-1-maxime.chevallier@bootlin.com>
References: <20261216090829.584729-1-maxime.chevallier@bootlin.com>
Date: Wed, 16 Dec 2026 19:09:42 +0800
Message-ID: <20261216110942.b344bf77f417f76c.reply@cmss.chinamobile.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Maxime,

> +        after = int(cmd(carrier_changes_cmd, host=cfg.remote).stdout)
> +        link_changed = after > before

Mocked the clock and link events locally. Bumped carrier_changes
200 ms after the local link came back up.

Old code cached False -> next require_controllable_lp() skipped
without re-probing.

Your patch picked it up on the second poll and the peer-advertising
check actually ran. Kept the counter fixed in a separate run and
still got a skip.

Reviewed-by: Xia Yan <yanxia@cmss.chinamobile.com>

Thanks,
Xia Yan


