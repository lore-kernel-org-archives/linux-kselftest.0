Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796629914;
	b=CEdFo66Z6O3ydK20M80QI8XYO72rUnk5x7uOcNUeV3612zSisO3JZNtnkw17525brwc4
	 88is81Z1/OE2pFBpNMmTOlzUyVtciOxyeeXEGWEmvuE6vTrLweqV8OvdxdxRLess0OQpt
	 RNEDg86cVYG4wbX26kG+zrdjlnPYG8mtn246LDE+PDFhUYMn/amwl6p4mDfPIOkpeZajd
	 pBEEp7pES2AwVOcPy0WZfdpLS5LltN4/cNyl/cEqBHsQK7cJxbYIkiuZUdW3niN31PKG0
	 bQIGC5t9fwhKx1uwYBL8yCrubKB2fmnStqN41lvEbS9LHf42EqG78yyx6QZ7a2BOWQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796629914;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=PFoKs7KYqlpyVUxyVM23PmbTZtBy9usQUy5wvDNFhss=;
	b=a8iTrNDTKC2HOOofpENqi6oQn2J6FN7D5zOf/5BYwL3X3B7nzlGBtWPvXLYJs63MPMEY
	 f17V0iFtdLCSPhiStSdOB9rsznfW+tGPt7euv1mEVt2QUjijz75DlSh0+5eOuO/6p96LB
	 7iW4TpChgPtWBGvcZhqX189XNqbtXRRJ/+kweBubywjnSt0qZ1t9B1ajTfmWvxG4ZVdAj
	 +S/0CQpgz8ayx67f2awt7cajP9dhwinsnJwIvqbwU+X6OAUDy3C0rHJorKcVHSY2s+rZt
	 vkdlX2E9IiF3kSCGK4RjyBmZIZo0IG6iHO8b5+PkRBshPJlxbIwyfbTQeKQkXIee+Sw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=VT+NiliT;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87C39606A321
	for <linux-kselftest@vger.kernel.org>; Mon,  7 Dec 2026 07:51:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87C39606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=VT+NiliT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796629913;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=PFoKs7KYqlpyVUxyVM23PmbTZtBy9usQUy5wvDNFhss=;
	b=VT+NiliTOSZa+NeN7F/j0gEWLCHTOMD55BO2oiVtGvaAnZayS84b21vOW9OPU+qemq/6CZ
	tTxzoG/8TgsY4xi2oj3bTuh+DPhZ5gTCMcMeHvClsATk6624QMgf8PTZXOZYO2ZGl+Aw+3
	RqimfGm1OTezOKI5yF8wmoJjiAi/Rg8=
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-41-hA0SD04JMImWMUsmcFPGEQ-1; Mon,
 7 Dec 2026 07:51:48 +0000
X-MC-Unique: hA0SD04JMImWMUsmcFPGEQ-1
X-Mimecast-MFC-AGG-ID: hA0SD04JMImWMUsmcFPGEQ_1796629906
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 07C771945CAD;
	Mon,  7 Dec 2026 07:51:46 +0000 (UTC)
Received: from poros-thinkpadp16vgen1.redhat.corp (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 9305818011F5;
	Mon,  7 Dec 2026 07:51:40 +0000 (UTC)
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
Subject: Re: [PATCH net-next v6 14/14] selftests: dpll: add reference leak tests
Date: Mon,  7 Dec 2026 08:51:05 +0100
Message-ID: <20261207075109.961071-6-poros@redhat.com>
In-Reply-To: <179631217187.3146.6072670993050508350@kernel.org>
References: <20261202153223.2725780-15-poros@redhat.com> <179631217187.3146.6072670993050508350@kernel.org>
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
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.93

Thank you for the review. The probe device is covered by the change to
dpllsim_delete_device() that the review of patch 2 led to. The name
leaves the record once the device is gone, and the device
test_basic_reftrack() removes through destroy_device() goes the same
way.

On the result of the stress script you are right. On a kernel without
the tracker the probe test and the final check skipped, lib.sh ranks a
skip above a pass, and the script ended as skipped with all five stress
tests passed. In v7 a full run of the stress script marks the leak
check as something that comes on top of its own tests, and the skips for
a missing tracker are still logged but stay out of its exit status. A
run that TESTS restricts keeps them, it may hold nothing but the probe
test and the leak check. Whatever else the two tests report counts as
before, and dpll_reftrack.sh, whose subject the tracker is, still ends
as skipped there.

