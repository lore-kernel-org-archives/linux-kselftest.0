Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797328516;
	b=dWUcq5QQgXQUWSLxy+fCEGbVqOJd+r/DU/xrxR55TaMJnEneHzZ+5sjK12NgVdCBlaH+
	 OWF6ch4kqCvmvKFJlT23XoJcUlwVF31D1L4/B0lgL8UW+BAudhtRzoLARo/cbYc9rUC1M
	 LuKi8Ks/EHNtyapvpZfO9BRyBUSwdf055axXPAKk69XihjykTMeQXbJkvGzQMZYu7JIAm
	 PJRDBMTgYDEiFYSrb8Yog76axifN1gb18iWVjmlRKtycPaeNiHAZQKs8T1tJMCfIFT3g/
	 HouijRl+mKWr2/gBbV6bq5gHrerv8U/2pHNFg0Wokj3OS/PVFYWFs+THXuFHFUBl1Sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797328516;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=K6uzyJvX3BJx5DAksbI5la18iAiqT9gFPZGZLTNAJV0=;
	b=aRSszRj54pF2ql290Nro9+58Axs46T+aeA3Z8FUNvFD7AZlnneCpQVkNCJ6IP5QyYCGq
	 D5AHY7MTNtv+COS4wCVq7JJs2CPmH41m9Q03UnFtK61JRawuK3+McQFMXZEAcdvwZsYI0
	 xvxXZAjtTZrxI11aoSL4/ith97EvIB1I//mlegJmBWZvR5Ubob8CpmHTL4BqqQ8OM5w4Y
	 4jTGA85i1NorXSnrYtttOlpe2Xti4c6Xx5RQqf5t5jlo3jbC1u6bJaIRlhvntkQVnRNkt
	 RNlIWNgz/f3kieQp7SE8gAFUaajV5021ghOmFMfSVU8f02DlZYW5PYesW4H4LEIJUrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=YXUmULui;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1BC4606A33C
	for <linux-kselftest@vger.kernel.org>; Tue, 15 Dec 2026 09:55:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1BC4606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=YXUmULui
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797328514;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=K6uzyJvX3BJx5DAksbI5la18iAiqT9gFPZGZLTNAJV0=;
	b=YXUmULuigf+pKjgENku2A57Wr4nxw1HstgyhjQbRL1fTKlIJyZpCKyOQjiG07m7vGIXThM
	Klgk1Xp//zgSaWBeg49g7BDtfcQ2K/EwgaqbS/DtgfhI9NiZmLVCZhf1TbsopscZRJcmVd
	xffBnmPWVvvJETpKG6TfY+WwqoPWqtU=
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-529-JFoWV70LNke_gpdEZWklzg-1; Tue,
 15 Dec 2026 09:55:09 +0000
X-MC-Unique: JFoWV70LNke_gpdEZWklzg-1
X-Mimecast-MFC-AGG-ID: JFoWV70LNke_gpdEZWklzg_1797328507
Received: from mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 79AA51800476;
	Tue, 15 Dec 2026 09:55:06 +0000 (UTC)
Received: from poros-thinkpadp16vgen1.redhat.corp (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id A1FED428;
	Tue, 15 Dec 2026 09:55:00 +0000 (UTC)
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
Subject: Re: [PATCH net-next v7 02/14] selftests: dpll: add test library and device lifecycle tests
Date: Tue, 15 Dec 2026 10:54:48 +0100
Message-ID: <20261215095452.3030986-2-poros@redhat.com>
In-Reply-To: <179686145712.3148.13851967486718643287@kernel.org>
References: <20261207120849.1074905-3-poros@redhat.com> <179686145712.3148.13851967486718643287@kernel.org>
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

On Thu, 10 Dec 2026 00:10:57 +0000, netdev-bot+sashiko@kernel.org wrote:
> Can the name still be recorded after its directory is gone?

Yes, for a moment, and that is the side the helper errs on. A signal
that comes while rmdir runs is handled before the name is dropped. The
cleanup then looks the name up, finds no directory and removes nothing.

> Another dpllsim user might create a directory with the same name (std,
> st or cycle followed by the clock-id) in that gap. Wouldn't the cleanup
> then undeploy and rmdir that device?

It would. That takes a signal in that gap and a second root user that
creates a device under the very name the run just gave up, before the
cleanup gets to its check.

> Could the delete side get a matching order? One option is to clear the
> record and untrack the name before the rmdir, and to restore both if the
> rmdir fails. The other is a comment saying that this window is accepted.

The first option opens the opposite window, and that one needs no second
party. A signal between the clear and the rmdir leaves the cleanup
without the name, and the device of the run stays behind.

I ran dpllsim_delete_device() both ways against a scratch directory,
with a TERM sent at those two points. As posted, the cleanup has the
name, finds no directory and does nothing. With the suggested order the
directory of the device is left behind. Of the two orders I keep the
one whose window cannot leak a device of the run. No change here.

