Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.162.73.231
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797514230;
	b=yYoVbYpSr/RG6L3aWv40w+DVapq+3a7wGLYYQRzuJ3P0uvDr7dACnaxyhEfFxf5vDd68
	 idlyaB3O3GtgCaH0oxmffx30jNbz7EouaK7fz11Qcr1vkw2nNwsCJIWgohrNHAOYcX/8I
	 FqZdh5nIXazdtmrn3TGMgNqQf+YMnI/hMEw0B2whI5XkPKVfgA7kH2+cfnKh1FlG4Kf7q
	 HRR1qBrLO4TssUsVhUyNXM0Y/tGPNDwHIJHS2bsdHaoTMDOIjmYA/l50aVEicGDH10YOj
	 752h+/LY299SCHPppTxS9Zz8b35lOoDONce8eAFsN5/+mhEd+ctUJ9kXDqhTYT/o6AQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797514230;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:X-Originating-IP:X-ClientProxiedBy:Content-Type:
	 Content-Transfer-Encoding;
	bh=NfcnTq15G/I26WkApUINyJ6Art8DsrIg+2OocdoJaes=;
	b=UB+Pyyw0L42Hx0mhtb7FUvwZxSC628NPbYw9TwVVly5M7WtQ8pmOrjO2XYZQAYGCIry9
	 vEu4yGQQlx9vO7RnW7v9qUBl04Duw587grPgQuYHJT6OjsVUMXQHojMUVaGR/E0Ix2Bat
	 TZF/EfLltRim7co2oCouLimD8pUtlVzgYMhlTWTH8+cILUpERVfz203dKIyvkOSVHZCNw
	 4BDWZnAJPr1uRKpt2YYRRSHUuRABL1LIUy0YyC+QtJGRk7CtJZiZehTiPVXWLvZe1DheL
	 8uBZyFGWwfRotvPkBo/Hu+DqJnZPqf1FlNtK/0ULhINCev6JngQBb3UV4zsdn514SpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.com;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=brg4nuDK;
	arc=none smtp.remote-ip=35.162.73.231
Received: from pdx-out-012.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-012.esa.us-west-2.outbound.mail-perimeter.amazon.com [35.162.73.231])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4837606A31D;
	Thu, 17 Dec 2026 13:30:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4837606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=brg4nuDK
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1797514229; x=1829050229;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=NfcnTq15G/I26WkApUINyJ6Art8DsrIg+2OocdoJaes=;
  b=brg4nuDKimP1k1zpWtctrnNyTrMXcp6XiuoV1ol17VW9TFmOTq8eXdZz
   aHu2yq3c+d+1AzqYMNSYl6j3TsHxp0Le8YDwRfIL4WVxaj8dI+82JGMDz
   IOvVjx47z5XFMz2tqLOHD029ogGoY63tMHpcIUi7SvUW6hK8kPeP6d0Ty
   80kHlhd7ZJ/eff/Fhr75+6s7gW2J3YWZpY6/+HbdeeQqBqUFb1pdQRoEH
   WrkHrkLEeNnSKKwrPR41tPLyFPnIZ26iARoCqvJSG1EbMTVABNP5OwbDi
   DKtA7fA/pfg91I6XZ/R8iPm8biAse9WlvwyWhZZACQe9zyWOuOeAb4MEm
   w==;
X-CSE-ConnectionGUID: FQuOc5nbQN+0GQREnOfomg==
X-CSE-MsgGUID: nLLfvjIJS+29bIC9xdMX7g==
X-IronPort-AV: E=Sophos;i="6.29,107,1794873600"; 
   d="scan'208";a="37111917"
Received: from ip-10-5-12-219.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.12.219])
  by internal-pdx-out-012.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 13:30:27 +0000
Received: from EX19MTAUWC001.ant.amazon.com [205.251.233.105:29808]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.10.47:2525] with esmtp (Farcaster)
 id dd62e3af-2d05-4a33-9268-8af19f4e4d97; Thu, 17 Dec 2026 13:30:27 +0000 (UTC)
X-Farcaster-Flow-ID: dd62e3af-2d05-4a33-9268-8af19f4e4d97
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWC001.ant.amazon.com (10.250.64.174) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Thu, 17 Dec 2026 13:30:26 +0000
Received: from dev-dsk-sieberf-metal-1a-7543e84d.eu-west-1.amazon.com
 (172.19.116.227) by EX19D001UWA001.ant.amazon.com (10.13.138.214) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57; Thu, 17 Dec 2026
 13:30:24 +0000
From: Fernand Sieber <sieberf@amazon.com>
To: <mingo@redhat.com>, <peterz@infradead.org>, <juri.lelli@redhat.com>,
	<vincent.guittot@linaro.org>, <shuah@kernel.org>
CC: <dietmar.eggemann@arm.com>, <rostedt@goodmis.org>, <bsegall@google.com>,
	<mgorman@suse.de>, <vschneid@redhat.com>, <kprateek.nayak@amd.com>,
	<linux-kernel@vger.kernel.org>, <linux-kselftest@vger.kernel.org>,
	<nh-open-source@amazon.com>, <hborghor@amazon.de>, <fmubeen@amazon.de>,
	<dwmw@amazon.co.uk>
Subject: Re: [PATCH 0/2] sched/fair: Stop core-scheduled siblings trading rescheduling IPIs
Date: Thu, 17 Dec 2026 15:30:22 +0200
Message-ID: <20261217133022.37910-1-sieberf@amazon.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261109194827.87349-1-sieberf@amazon.com>
References: <20261109194827.87349-1-sieberf@amazon.com>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ClientProxiedBy: EX19D031UWC002.ant.amazon.com (10.13.139.212) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit

Hi Peter, Vincent,

Gentle ping on this series. Since 0b9ca2dcabc3 ("sched/fair: Always
trigger resched at the end of a protected period"), core-scheduled SMT
siblings can trade thousands of rescheduling IPIs per CPU per second
while each keeps running the same task: a repicked entity keeps an
expired protected period, and the core-wide pick's update_curr() on the
sibling asks for a reschedule every time. Patch 1 renews the protection
on a repick; patch 2 adds a selftest that reproduces it.

Happy to rebase on tip/sched/core and resend, with Cc: stable, if that
helps.

Thanks,
Fernand



Amazon Development Centre (South Africa) (Proprietary) Limited
29 Gogosoa Street, Observatory, Cape Town, Western Cape, 7925, South Africa
Registration Number: 2004 / 034463 / 07

