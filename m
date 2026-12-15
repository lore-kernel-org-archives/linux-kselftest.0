Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.40
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797356959;
	b=zwVbal0AIWDQxwqCMDc+O6lr+ctYgHQsRc+R2xLZ+Z8c8Ghdg2fkfWkI56IAimENApcy
	 Jii2eL/lu5qc77EWQUiRKcqJyl3EhKq3rvUVt/K6Iel+xW6vJG7jsuJqj3GzRpC+MDOoD
	 aws2429YywthUVTUBmxri/tMMVCLZ7UnWfeHKYf9GP1AIfAhAdrv8Ig+UWgyhUtzsmhnL
	 ZVZom30moW3Bu3qDVjJEX43FiAEQuKml9Po2npedTuxLiwtjkl8abdPSyDRbXWQGWovqI
	 cTLRiDACz17DFCLScTI5Yflz0zPo+tnoELB726MAFTACLIapYSMCw3TNGDMKerauX4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797356959;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:CC:Subject:In-Reply-To:
	 References:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=QC4gQI3QG1amwz//8dhXdjOgz7a5g4LtgfCJfJrETXg=;
	b=DpwxoKGY3Rs16keCektrl/RTg+s9NTAe51xSKAJbsrdW7WM7DzLvwoZfJZBX0siRqwm9
	 4ewSlxJ2pgfou3hjQZUTm208RXVhlyVuRFNT1hsFkKeRHRkOX+Ggz8e7Ns4hE+nJsKE2D
	 jF8xqqYgb8eNVPZDYInqe4wpwsq3MJzhpdnWta86vE1dtjduZcOetRpc18JpbGFlJvdbT
	 gMkgzkeUNT1GWnvs9xcPAfEl95h31NEtHXL7mSjmbgihm5ni8BSOTVyk4q5Rm73OYvMgN
	 eHZWRxMKPD77dHlIlhmqBHfXd2/0RbieerAAH0y70KMGOeF6P48a9i7uByFHgnATAAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=detOo+FY;
	arc=none smtp.remote-ip=95.215.58.40
Received: from mta1.migadu.com (out-40.mta1.migadu.com [95.215.58.40])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9D21606A31F
	for <linux-kselftest@vger.kernel.org>; Tue, 15 Dec 2026 17:49:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9D21606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=detOo+FY
X-Envelope-To: linux-kselftest@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=QC4gQI3QG1amwz//8dhXdjOgz7a5g4LtgfCJfJrETXg=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797356956; v=1; x=1797961756;
 b=detOo+FYcWwKG7yCd9O5i6Smw+XixV03647pjGIaXk5ilS8J/0CX1cp+AhINnsufHVAYmn4U
 iJut1I/2sm1xpFKRJPYtAhG3wK90aaeb+kwJJcDY+xC6uZcKUTeLH8z0DOH1ddHK6TBUikIAz2N
 UKDvbfHcFUc50xftK2hdJ588=
X-Envelope-To: linux-kselftest@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 81a4aaa3a06e136a;
	Tue, 15 Dec 2026 17:49:16 +0000
X-Mizu-Trace-ID: 81a4aaa3a06e136a
X-Migadu-Flow: FLOW_OUT
Date: Tue, 15 Dec 2026 17:49:13 +0000
From: Bradley Morgan <bradley.morgan@linux.dev>
To: Jens Axboe <axboe@kernel.dk>
CC: brauner@kernel.org, linux-api@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-kselftest@vger.kernel.org, oleg@redhat.com
Subject: =?US-ASCII?Q?Re=3A_=5BRFC_PATCH_0/8=5D_exit=3A_Add_NANA_-_Not?=
 =?US-ASCII?Q?ification_Aggregator_for_Nested_Activity?=
In-Reply-To: <90b914fa-663f-4e37-a318-0e4cb027cd59@kernel.dk>
References: <20261211192621.1056520-1-bradley.morgan@linux.dev> <81349221-730a-4528-a2cb-5fe0b3851539@kernel.dk> <EE77A77B-139F-48D4-93C2-A40959445937@linux.dev> <90b914fa-663f-4e37-a318-0e4cb027cd59@kernel.dk>
Message-ID: <31B04909-7120-4FF9-B791-182E27D1F9C2@linux.dev>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain;
 charset=utf-8
Content-Transfer-Encoding: 8bit

On 15 December 2026 16:00:54 GMT, Jens Axboe <axboe@kernel.dk> wrote:
>On 12/15/26 3:19 AM, Bradley Morgan wrote:
>> Thank you, so so so sooo much for trying my series and deciding io_uring
>> should be the home, I have one short question tho, what about rusage?
>Have
>> you tested/accounted for that? Since it seems you've got a better rig(s)
>> then me :)
>
>It supports rusage, but if you want that with your waitid with
>multishot, you need to use provided buffers for it to have a space to
>attach it. multishot works with a CQE32/CQE_MIXED ring as well, but then
>you don't get rusage. So yes, it's all there.

That kills one of my concerns, but what about sync callers with no ring?
(Edge case, but let's look)

>
>

--- Thanks!
