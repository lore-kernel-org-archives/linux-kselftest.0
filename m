Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797328510;
	b=3GQY/3q6avTRQnGlYSMWnXb0T1cId/dS1Wy3c9cRa5O70/DqCFDo1jtocH27aPIjxGAa
	 HqtpM4HuqF4rwJ/2Fap6Nak4lLTcP/8LG0xai+TQ/r6N3UH+c6bYYRDJQZPRh0expPFcW
	 wEviLT/WufhS5ye53l9eOaftuaYc+izHNYLMWz35BgwSXSloDAiedQJalMy9MlQLSuqmH
	 NySS/PXnQEQKp7tFKoyLRk8Ge7Pc3L5EkXHkkvZp8kHTp6TQ7oOu2Zz82W2PvXnWdv5qJ
	 iJJAcDF9th4k5U7JTCdukOVOhorPE27pej7Z4KCTzXezogMX7jyKLA30SkC5TO14c1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797328510;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=PVGJWxZ2gBJ0ShJfWcszm9UJ5mX/r0f9DzIDxT7D/0k=;
	b=qX+1DP6i7e1JTa6L8Ser/3ISRBOp4pzR2s/WVEL9bTddjMMI17+lXJt23Hnflh/wLLVa
	 b8dvGwS4ojUKTorBinC7xuY/GHxZXS13IFi/F+0p/3/l4kQgmZx3nQ0XP/BUl1hGPSMgo
	 JhH2bNml8ienf3P7zIa+5wJhSGWZ9iHdg2tX3m7h/iyl8HZCA1W8xMyIyOkSywxsUbMf9
	 GgpSc3Q13kLISrh/pk8Rtf1SjXRZdaL1jO2fSPYieax2YmZWg1uMRNt3GqoxkaApA9aXD
	 DI/u5UAQmj7gHenVdkGUAMpCTklKaRkIGZl1dBY1ncE6H8oWxoAjg5D8/alXDk6Uo6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ASuzaE0i;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 934EF606A32F
	for <linux-kselftest@vger.kernel.org>; Tue, 15 Dec 2026 09:55:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 934EF606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ASuzaE0i
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797328508;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=PVGJWxZ2gBJ0ShJfWcszm9UJ5mX/r0f9DzIDxT7D/0k=;
	b=ASuzaE0iPK8ybL9fVgzbN0w5EkFF9bZvtBH6rE4D/DSeR6rBVX7l+v93/Y1wM1oCqAhU/f
	XPYDcAIHqfvkfR0Jk8Y00JVhKWaieZrvUTQcbMNCkfbwJUYp0Wbh1Tm1qLg1KGOQOb0rJW
	GVXDtuUKONqgBJfh1spXQl2pLsycLVg=
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-82-t4BG1wCvPEKN8dz6eIeGcQ-1; Tue,
 15 Dec 2026 09:55:03 +0000
X-MC-Unique: t4BG1wCvPEKN8dz6eIeGcQ-1
X-Mimecast-MFC-AGG-ID: t4BG1wCvPEKN8dz6eIeGcQ_1797328501
Received: from mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 47D37180047F;
	Tue, 15 Dec 2026 09:55:00 +0000 (UTC)
Received: from poros-thinkpadp16vgen1.redhat.corp (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 20CDB420;
	Tue, 15 Dec 2026 09:54:54 +0000 (UTC)
From: Petr Oros <poros@redhat.com>
To: netdev-bot+sashiko@kernel.org
Cc: Petr Oros <poros@redhat.com>,
	netdev@vger.kernel.org,
	corbet@lwn.net,
	skhan@linuxfoundation.org,
	shuah@kernel.org,
	rdunlap@infradead.org,
	jani.nikula@intel.com,
	vadim.fedorenko@linux.dev,
	arkadiusz.kubalewski@intel.com,
	jiri@resnulli.us,
	ivecera@redhat.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	linux-doc@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: Re: [PATCH net-next v7 01/14] dpll: dpllsim: Add simulated DPLL device driver
Date: Tue, 15 Dec 2026 10:54:47 +0100
Message-ID: <20261215095452.3030986-1-poros@redhat.com>
In-Reply-To: <179686145546.3148.2200595601047396201@kernel.org>
References: <20261207120849.1074905-2-poros@redhat.com> <179686145546.3148.2200595601047396201@kernel.org>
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
X-Scanned-By: MIMEDefang 3.6 on 10.30.177.95

On Thu, 10 Dec 2026 00:10:55 +0000, netdev-bot+sashiko@kernel.org wrote:
> dpll_device_get() deduplicates on clock_id, device_idx and module
> only. So if userspace writes the clock id of a built-in hardware DPLL
> into clock_id, dpllsim_dev_deploy() gets the hardware driver's struct
> dpll_device back instead of a new one. The documentation describes
> that setup as supported. dpllsim_clock_id_in_use() cannot catch it,
> because it only looks at the other dpllsim instances. Your own comment
> above that function describes the same aliasing, it just does not stop
> at the dpllsim instances when both drivers are built in.

The mechanism is right. I ran it with dpllsim and a second driver that
takes its clock id from userspace both built in, netdevsim with the
DPLL support of the follow-up series. With the same clock id the two
got one dpll_device, and the one that registered later overwrote its
type.

It is not new with dpllsim though. The key belongs to the DPLL core,
and a clock id set by userspace is in the tree already. zl3073x has the
devlink parameter clock_id for it, which
zl3073x_devlink_param_clock_id_validate() only checks to be non-zero,
and after a reload the value goes to dpll_device_get() with
THIS_MODULE. I have no board to run that case, but nothing on that path
keeps a built-in zl3073x off the device of another built-in driver
with the same clock id and index.

Either way it takes root writing the clock id of another device on
purpose. The selftests cannot get there, they skip a built-in dpllsim
and hand out clock ids from 96000 up.

> How do you want to handle this? Restricting DPLLSIM to modular builds
> would keep the module pointer distinct. A check in the deploy path
> alone would not cover the case where dpllsim goes live first and the
> hardware driver probes afterwards, since the hardware driver would then
> get the dpllsim device. Is there another key you could pass to
> dpll_device_get() that cannot collide, or should the core help here?

I would leave the series as it is. Two built-in drivers with one clock
id are for the core to tell apart, a "depends on m" on the simulator
alone would not change what happens to the others. The sentence in
dpllsim.rst about a clock id that a hardware driver uses is true while
the modules differ, which is the build the selftests ask for. With
both as modules the same run gave two devices, and a lookup by the
clock id answered "multiple matches".

