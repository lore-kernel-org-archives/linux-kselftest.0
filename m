Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797328522;
	b=QQjeV9GJNyJJwguhblpLRYSn0s4scaN68NtnYs9fp8oXPaCt2fFcC3rUrwZIlM+HhM7Q
	 kPbc+1RVHs8EfhPRtnu84CfsbUYU3BYuv5QuLIfc/EikHPfbdANscJJ8uNlNb2xuB/Cwm
	 uezIT5AK5dHwG7EMWOAckWtZy9utbkJZvVXzHcVg8m9QhbIaLf89driZ5K+iNep5E0dhi
	 ZwdkbflV7I/Ncbcs/MOrcTy/6QVsKxFGVpqakrQ1/CE7djmRQcqOFkrTsdX/qoxzH33Gr
	 cbnk8qI+br+e0bLil4ZFRXQ0a2uHzwW2sScz6YigN3VpbQE9vsB7Y8bmtC9TyE10WjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797328522;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=r318oXUCaqs9EOhdUzbol8lQ3wHWO2SIYE9VBaHHDHM=;
	b=hV2TuhdaoEB/GVA/g2PdURub0YruYYdiqdxwztWzajIZtcMiqGdjmGgJ1MAVrF7L3ZZh
	 JJe0+4pHAxjWn5mTFnTZ66PSch3Ab0T1TcgeyZYssiureFFdy5bRk+C1QtX3Kfz5mIn2k
	 IIXBN5sD0IsSXqRhY/GInlr6HyVibmXZ4/gEffuXrt5gBI2jaz/8uZ/Auc2pUlByhqg4Q
	 0EZ9IBoZVTEU2LdcH3PhSXGR1Aff63b0oEbgkLo5eTjwu4an8GlCCdzxLBJAZOfTYajHd
	 e/cyuPDE07xX+RSxHcvEb/iqXRjH7ZD1w19R+6RWvMgKkNvBprEIg8GzdlElpshNTbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=MjMZHRXw;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51742606A32C
	for <linux-kselftest@vger.kernel.org>; Tue, 15 Dec 2026 09:55:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51742606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=MjMZHRXw
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797328520;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=r318oXUCaqs9EOhdUzbol8lQ3wHWO2SIYE9VBaHHDHM=;
	b=MjMZHRXwXSAxPS6rfltsFnVM2zjR7dJs+l8+wMm+2xPioDLdz9cLm2xhkoUmB2pbzwR/j7
	5esECLxpQsHJ0FgDeIpSK04m1owsRumNA9mOXTAtTP4im+yyPlyxuFsZ6NzG1DboXl6pvA
	NODcmrf753fpV16eXYjZaq1ze8J3xnU=
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-502-mEwqv6BfMnC05CHjVmWpCA-1; Tue,
 15 Dec 2026 09:55:14 +0000
X-MC-Unique: mEwqv6BfMnC05CHjVmWpCA-1
X-Mimecast-MFC-AGG-ID: mEwqv6BfMnC05CHjVmWpCA_1797328512
Received: from mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id C19E2195609D;
	Tue, 15 Dec 2026 09:55:11 +0000 (UTC)
Received: from poros-thinkpadp16vgen1.redhat.corp (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id C1529420;
	Tue, 15 Dec 2026 09:55:06 +0000 (UTC)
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
Subject: Re: [PATCH net-next v7 07/14] dpll: dpllsim: Add support to get/set priority on input pins
Date: Tue, 15 Dec 2026 10:54:49 +0100
Message-ID: <20261215095452.3030986-3-poros@redhat.com>
In-Reply-To: <179686146032.3148.9507926800455684344@kernel.org>
References: <20261207120849.1074905-8-poros@redhat.com> <179686146032.3148.9507926800455684344@kernel.org>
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

On Thu, 10 Dec 2026 00:11:00 +0000, netdev-bot+sashiko@kernel.org wrote:
> This problem was not introduced here, but the new prio callbacks make
> it easier to reach, so I am raising it on this patch.

This is the finding from patch 1 once more, the dpll_device that two
built-in drivers with one clock id end up sharing. I answered it there.
It comes from the key of the DPLL core, and the clock_id devlink
parameter of zl3073x leads to the same lookup.

> How do you want to handle this? One option is to restrict DPLLSIM to
> being a module, which gives it a unique module pointer. Another is to
> have live refuse a clock_id the dpll core already knows about. Would
> either of those work for you, or did you have something else in mind?

Neither, for the reasons in the reply to patch 1. This patch stays as
it is.

