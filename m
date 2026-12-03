Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.246.68.102
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796311645;
	b=hPAhVQ1k41GAIGmBlqN+SMHBCXAW7UPuBsD5S2oZLus1a1sdVTQ+4FTQ4jOzsYvE+ikx
	 QuJ3y7w8FC9vUzYDEi4qUvPkJ3wk5MByyTGRZpcpQRY/65kQtuzP/v5KS7piXIwQiiRSK
	 N4bT34H2MXdRVuXOyucbmIHLAgv7XiZnf1rwlvZSQqY5KA7HtUEB4hTitMyPPZjZqKiwh
	 D7gAnbxf8iSgGQOackfDLf1TZ7FnYZ9gJkBewFmWomxyIBCaepaTwfWUImA2XkkiJ1vwv
	 UA7DKfaI35lBWIJXQUcTSAcm8Pdh5GUo6zsarU1JeQScwi99sHF1IErtRzQLE1D1pdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796311645;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=Nynn3NJurKz55vzU+DMjAyH+6V7FTsbR/aewAM8Por4=;
	b=M2o+FKjRFldVS5PL4QYA9lY1Sw+txhz/IwKzeJy4W5CG+QywAaB/gvQFSrwqZCLON5BA
	 m/WIy498QEaUKle4FYcKOH89lny3dLNwDdtTQr849WUR9Kc4qt0+8CrmS6a5SDCU4Va5V
	 ZiG3ixahI/OPhU9kB493AHyizYamgNrj2sSbKgQ7Ys8iujaeuLTU3VpUBa4CfhuomiED8
	 15k8GfKUv5gjLPNB1szB3qK6/Q3P9GozsTPA6jaPH4uGZkwjBcq0iIMnu4s1xGh4RNnyy
	 i+WrBO2gloBJ83tnPbSCHEBvhXPWXt3rjNnnV9i4CSD3fOGXPXUPBEkB7f1YmJzCbaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.com;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=t5HZ+ssx;
	arc=none smtp.remote-ip=44.246.68.102
Received: from pdx-out-003.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-003.esa.us-west-2.outbound.mail-perimeter.amazon.com [44.246.68.102])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8562E606A32C
	for <linux-kselftest@vger.kernel.org>; Thu,  3 Dec 2026 15:27:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8562E606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=t5HZ+ssx
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1796311645; x=1827847645;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=Nynn3NJurKz55vzU+DMjAyH+6V7FTsbR/aewAM8Por4=;
  b=t5HZ+ssxVmUP+uCgH9w13r30dviOI7lXLqln7FeYig21O3/PrCIZtCum
   3/pzWmdI41dHlkuaHD/yabnDvqCcrDH4xkcZ75d9jD+N6Q9BOvDOZEexM
   DrSQqC2XzQFaBckDTkoRCm8SPU68ZRiRHAbYUaFcNzjpjn3g4c75fdf9r
   C8tcHSbZrVtFUHKHi3Npxl9q2NDQzbDJyeUNrVFjbVnl3uw0NG+ILZ3xi
   Wk/TtKtApDnmyZS11iRGGWy8AOZ/pBT34jkMzhbPhsW+dFJ3kLpDGk75j
   24GeBXqkNXZl1JlLepBKlUSta9TaYx/0FeFlb9GlPtkMKR6MwFpbvDvR1
   w==;
X-CSE-ConnectionGUID: u5T0wgFsQuSJGlo43mETrA==
X-CSE-MsgGUID: 7hK3bA1gSDyqF7kBUA2peA==
X-IronPort-AV: E=Sophos;i="6.29,248,1794873600"; 
   d="scan'208";a="35734693"
Received: from ip-10-5-12-219.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.12.219])
  by internal-pdx-out-003.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 15:27:25 +0000
Received: from EX19MTAUWA002.ant.amazon.com [205.251.233.178:27278]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.48.230:2525] with esmtp (Farcaster)
 id 074ee8bf-e12b-41ea-83c0-51bfafd084e6; Thu, 3 Dec 2026 15:27:24 +0000 (UTC)
X-Farcaster-Flow-ID: 074ee8bf-e12b-41ea-83c0-51bfafd084e6
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWA002.ant.amazon.com (10.250.64.202) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Thu, 3 Dec 2026 15:27:24 +0000
Received: from dev-dsk-jamz-1e-e35f4cd9.us-east-1.amazon.com (10.189.35.140)
 by EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Thu, 3 Dec 2026 15:27:23 +0000
From: Jimmy Zuber <jamz@amazon.com>
To: Miklos Szeredi <miklos@szeredi.hu>
CC: <fuse-devel@lists.linux.dev>, <linux-kselftest@vger.kernel.org>, "Shuah
 Khan" <shuah@kernel.org>, Bernd Schubert <bernd@bsbernd.com>, Jim Harris
	<jiharris@nvidia.com>, Horst Birthelmer <horst@birthelmer.de>, Luis Henriques
	<luis@igalia.com>, NeilBrown <neil@brown.name>, Joanne Koong
	<joannelkoong@gmail.com>
Subject: Re: [PATCH v9 0/3] fuse: atomic open
Date: Thu, 3 Dec 2026 15:27:11 +0000
Message-ID: <20261203152711.4058852-1-jamz@amazon.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261121001608.996811-1-jamz@amazon.com>
References: <20261121001608.996811-1-jamz@amazon.com>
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

Hi Miklos,

Friendly ping on this series. I've iterated based on Bernd's feedback to
add dedicated types and a more extensible reply format. I'm hoping this
shape can enable a richer create/open capability without depending on
full compounds. We ought to be able to extend this operation rather than
adding many new operations or flags in the future. Also happy to rebase
if desired.

Thanks,
Jimmy
