Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.245.243.92
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796328250;
	b=4aq4Ze8OWu9N1WctDVA2gAZkPRybYWgJnsdno1tiYUqFEOFFGUB2w9O0WKsrjkfMoub0
	 CBSTL9vbXJXbIEKIfpN3LcM4tVt0HANMPogvxD+bWB44p+qeS2M16932CWYtjC9IF3QaI
	 wBXW8PeSzOcgXcFnBr5me0vF77s8t0D0KdYm3V9osNhc62pst8N3ttHCFdbwRE7lxq4L7
	 /GRYz/EF/aoQ3BL0tIVlO9T4B/TA6TXcciAFBC4aWrngCv/yvh3rpBq6CHMqhrIXm5vZU
	 m+5j3qG8ZkSdEBPd5hIocSZE9MWZszdbF+ayDv0AmuMydBBXM/vwm9we0SnBO6PhdDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796328250;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=pOzh01NzLDf8VY4jpN18zERCIX0Qw8Eo+bOGfR0RKu0=;
	b=1ipN8djZgc8sfWSNBm6pab/alSvd0WqenDW+XIQayxQUxM7te7iG+3EMSpbgTpoBIhp+
	 tmoUQKg6OYITbg4GZToMi6Vo7at1EkzuH3t3X9LIEYQ9jFxX9SdGN4IRNipn3Q24xrAk3
	 5+nPLZshe44OJlyw9SIXCVd6kNz5vrR5MuPec1UEZCeg6WfMkHmqBmiZmK06peoIfuw7S
	 5998r1W8wa3XEDg2wZc6GHnQui0AA5HXYjdLoWm5MQOpJ/Mas1rJlJ/DBCsyZm+WEnNXH
	 5LUm+0QoOuvOSqLCJSwwHtS/XjX8uL8b8ADE4LU1e+TiavPE54aiZVQBZQ1obGg2qJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.com;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b="DHO/PwVs";
	arc=none smtp.remote-ip=44.245.243.92
Received: from pdx-out-001.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-001.esa.us-west-2.outbound.mail-perimeter.amazon.com [44.245.243.92])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AFBC606A32C
	for <linux-kselftest@vger.kernel.org>; Thu,  3 Dec 2026 20:04:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5AFBC606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=DHO/PwVs
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1796328250; x=1827864250;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=pOzh01NzLDf8VY4jpN18zERCIX0Qw8Eo+bOGfR0RKu0=;
  b=DHO/PwVsjN6/yDk2QaLNljdh20PYX3CO46X3Ve+Qnx+e+eBmxDYzL8tK
   RQLYLj2mHaL3c9RbI85IrM+/nWUdIznzt+JCva19RzuOcRR4cJYF/ZZmg
   phfmcwHBl1rlAAjh4Gq7CqKwDUjgiT60EpwN0Qmb1RTL5aV3R/BceSam2
   RkfRLhWGJ5bqy+9rHD5pSsjBZvOz5YeUh3D4KEArfEcor473sn7JsIWhY
   hjpcORGMu6/BGBvckC1PAbr4WspWIRz+S4+Y8OqR1TFjqYcoVqnYSo3IL
   tNaTqbTizDySsciG8f3/SsSa1bKx+LDVOmFSLlKAQM2lu/KLOyhxTE2ZT
   g==;
X-CSE-ConnectionGUID: 8SD87DjTQAGZhURkqpwe0Q==
X-CSE-MsgGUID: Z+wsZ4bpTGSxZ55bgYN5Fw==
X-IronPort-AV: E=Sophos;i="6.29,77,1794873600"; 
   d="scan'208";a="35383555"
Received: from ip-10-5-0-115.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.0.115])
  by internal-pdx-out-001.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 20:04:09 +0000
Received: from EX19MTAUWB001.ant.amazon.com [205.251.233.104:24019]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.30.201:2525] with esmtp (Farcaster)
 id 1fd9ee7b-8a67-4e6e-87b4-a32b6ec2c53f; Thu, 3 Dec 2026 20:04:09 +0000 (UTC)
X-Farcaster-Flow-ID: 1fd9ee7b-8a67-4e6e-87b4-a32b6ec2c53f
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWB001.ant.amazon.com (10.250.64.248) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Thu, 3 Dec 2026 20:04:09 +0000
Received: from dev-dsk-jamz-1e-e35f4cd9.us-east-1.amazon.com (10.189.35.140)
 by EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Thu, 3 Dec 2026 20:04:08 +0000
From: Jimmy Zuber <jamz@amazon.com>
To: Bernd Schubert <bernd@bsbernd.com>
CC: Miklos Szeredi <miklos@szeredi.hu>, <fuse-devel@lists.linux.dev>,
	<linux-kselftest@vger.kernel.org>, Shuah Khan <shuah@kernel.org>, Jim Harris
	<jiharris@nvidia.com>, Horst Birthelmer <horst@birthelmer.de>, Luis Henriques
	<luis@igalia.com>, NeilBrown <neil@brown.name>, Joanne Koong
	<joannelkoong@gmail.com>
Subject: Re: [PATCH v9 0/3] fuse: atomic open
Date: Thu, 3 Dec 2026 20:03:53 +0000
Message-ID: <20261203200353.2399142-1-jamz@amazon.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <ac4c08e9-f348-47d5-966a-af84a381391c@bsbernd.com>
References: <ac4c08e9-f348-47d5-966a-af84a381391c@bsbernd.com>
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
X-ClientProxiedBy: EX19D031UWA001.ant.amazon.com (10.13.139.88) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)

On Thu, 3 Dec 2026, Bernd Schubert wrote:
> Review comes today, sorry for the delay. Do you happen to have a libfuse
> patch?

Thanks Bernd!

I've authored a PR for libfuse here:
https://github.com/libfuse/libfuse/pull/1689

Jimmy
