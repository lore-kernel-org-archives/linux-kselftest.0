Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=52.35.192.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797564211;
	b=2M8Hp6a7q0QmuSUOR0JelVzeiu2Tm81oo1dug/e9ZmVTXCFsfMfsikqVBX065Sp9aI3h
	 BRll9eGiMotlkM6U3/B96yFe+pmC+RcayY8acV1yZeTohM+M788a9sbQ6/6TOK4Pn3c2R
	 aG7gsYOmmcifOMLutOLN1RFxNiMkq0lqMdjmfKN2J+vZYs2QlWVao3gVZckU8C99u8m4m
	 NSu/rHkcPnp6bn4HCe/XRRwsArj1RYx4JZRnK2ufUf/a0yfLj8zzxmCqXAk23uvLKKDBt
	 9zusbcr0TXLmVIE6Q/AzH84sHZR421gqNkpOadn8Btyl216JbIkIZtga9gJ222qoetQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797564211;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=KzrLzG++z/pm4GaUtxTCIZDCKbviCLSAGogsfTWY6OE=;
	b=VRzmaHqM6qjzZZFwfonhZ4GAxdSf0sG0T21TC6SoBSlHPCZ6L2s5OILxuDALX+fjCj/o
	 ScZe1r+iYjGE+jAzjPONGkgN6Esd/RJQe+MxPHl5Tt8DSkrcU9z1NYJaLKUtKc4Ub77R5
	 zxWVJi8+2HyRmCB05U+nYVtOSm079h7slj6jgkwCRu6C+imZutCxZfc31UH7/wHVXPTk9
	 mm9MQu1ooWG1rIlW5Jgi2VHxrmkfLIJdrpqnny10tZkFfJNtn+g/n98W0AZU3fR1QyLJT
	 faHr3jdJlrhwmsb7lP9fYkVtqKnCxZV0BxYdFdFKiKyWp4aoHqS6oc4wN3bECYoNjlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.com;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=qGRyEYs+;
	arc=none smtp.remote-ip=52.35.192.45
Received: from pdx-out-011.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-011.esa.us-west-2.outbound.mail-perimeter.amazon.com [52.35.192.45])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7E6F606A32D
	for <linux-kselftest@vger.kernel.org>; Fri, 18 Dec 2026 03:23:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7E6F606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=qGRyEYs+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1797564210; x=1829100210;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=KzrLzG++z/pm4GaUtxTCIZDCKbviCLSAGogsfTWY6OE=;
  b=qGRyEYs+SBluOn6jt+Nr9Zm3EsC1+iT285XkEiV6p+MYQam517XDtGZ3
   tk8F2MZbeJ9LP4fGve+ZUNAK8fG4gyWyXWZvRtYpqEWlxkJl3v6hSyPAS
   8T9wt0f+tNFm39V+jW3RqI/PCppKjDk9wl8xQRevisLCKENiCKA9/tfRV
   VsjnhwKYShSe7sb54jkyndYAhSkogZCmtokbOkiekSrmNogtRheSegsH6
   CJcl6rVE0x0R8/PEpq5jh5d5y/thf9Qxzcgv8LRiRbjnX90tSYSrg/jX5
   sFBFAXg1KVYO+zFsFctaZBwAPISpMo+zWTmOMYlp2dA7GpOgclvFukVvp
   g==;
X-CSE-ConnectionGUID: Szp1etgnQwqbb0+jBLWiVg==
X-CSE-MsgGUID: cty05UyiSpKhNnhMt5hDvA==
X-IronPort-AV: E=Sophos;i="6.29,107,1794873600"; 
   d="scan'208";a="37057599"
Received: from ip-10-5-0-115.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.0.115])
  by internal-pdx-out-011.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 03:23:13 +0000
Received: from EX19MTAUWC001.ant.amazon.com [205.251.233.53:25229]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.28.249:2525] with esmtp (Farcaster)
 id dd986d78-8f82-448d-b1e8-0c94c448ff09; Fri, 18 Dec 2026 03:23:13 +0000 (UTC)
X-Farcaster-Flow-ID: dd986d78-8f82-448d-b1e8-0c94c448ff09
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWC001.ant.amazon.com (10.250.64.174) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Fri, 18 Dec 2026 03:23:12 +0000
Received: from dev-dsk-jamz-1e-e35f4cd9.us-east-1.amazon.com (10.189.35.140)
 by EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Fri, 18 Dec 2026 03:23:11 +0000
From: Jimmy Zuber <jamz@amazon.com>
To: Miklos Szeredi <miklos@szeredi.hu>
CC: <fuse-devel@lists.linux.dev>, <linux-kselftest@vger.kernel.org>, "Shuah
 Khan" <shuah@kernel.org>, Bernd Schubert <bernd@bsbernd.com>, Jim Harris
	<jiharris@nvidia.com>, Horst Birthelmer <horst@birthelmer.de>, Luis Henriques
	<luis@igalia.com>, NeilBrown <neil@brown.name>, Joanne Koong
	<joannelkoong@gmail.com>
Subject: Re: [PATCH v9 0/3] fuse: atomic open
Date: Fri, 18 Dec 2026 03:23:02 +0000
Message-ID: <20261218032302.1339779-1-jamz@amazon.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <CAJfpegs3VUTFMsARxOWCpoD2+RZjL9=SNerKnLCCkPBod5D9-g@mail.gmail.com>
References: <CAJfpegs3VUTFMsARxOWCpoD2+RZjL9=SNerKnLCCkPBod5D9-g@mail.gmail.com>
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
Content-Type: text/plain
X-ClientProxiedBy: EX19D031UWC004.ant.amazon.com (10.13.139.246) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)

Hi Miklos,

I prototyped FUSE_OPEN_ATOMIC on a network file system server (about
1.2 ms per round trip) and measured v9 on a 32-CPU client (Xeon
Sapphire Rapids), with the server's support switched off and on:

- Uncached open+close, 1 thread: 511 -> 616 ops/s, median latency
  1.94 -> 1.59 ms.
- Uncached open+close, 16 threads: 5598 -> 7089 ops/s, median latency
  2.69 -> 1.89 ms.
- O_CREAT open of an existing file, 16 threads: 5783 -> 8477 ops/s,
  median latency 2.68 -> 1.76 ms.
- O_CREAT|O_EXCL create, 1 thread: 168 -> 207 ops/s, median latency
  5.81 -> 4.57 ms.

Happy to share the harness and full results.

Thanks,
Jimmy
