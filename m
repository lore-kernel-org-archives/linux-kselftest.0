Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796629887;
	b=TxBE3ViKZveHUQxgYf7iTDgJ62Kj62+CULPinHjreT/QCJPmIoSruwotLK5rk9pUVaNL
	 g/ca2mLmlJfs4mZTfC4BW3ohKyqCDycZhYr2M4XECH3/p9u689ScIX2OwZZq/k3vJCfkd
	 Ev3aeDOVEXZ8DaeVCtI+iXePlVi5+QoLHgzeE1aD9nKvN5coesqaF6fR65MFeTju0szUe
	 imizLd2ZRwpwaGJPxVT8XiglHWlckDIMGIH58x9nArNGy52aiIEiTjOe8RU3LbBg4/ldP
	 Kzt864I8vwWYojqknWcwxgj76+7tnjvRheU7wVNuP6/8s3Qr3CPwrYbKAbZTw67debw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796629887;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=Q8svqpqPr8bxHx1idxYow6cEjsqt26ul0as5Zm4CltA=;
	b=vhTcSYIyq1Y/XGL0ExTBHc4tJd6vG7rpv2O3VdNJ1nMeB6Fu8KTRztEH9+cLiFFJ5TtS
	 QUk14JfPDQNeFbss0d1vLXvtXe2twK0UGzI6LUgPyZmzEEURUNtoi3R7eFXvPS2Dy2rhK
	 0r4m7vBqABwafbSmIuh5JKMrMKZXtK7ssQKlx5QV0IKUTTHgRfhWmtCH7TQItQGBytTtt
	 RVm9O9JhKXX6lu80p6v39jHZiCAkETjkggONp4pDkaB4poTB/rUE1Jlv5wcIQgKn1mj+h
	 yCYWvoitda+91GP1LUuob7hVvRRow4BSxrwd4LgtbWwIRmUbEHX5h7Fc6dIQCtDEroA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="EMq/GvP1";
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B66CC606A322
	for <linux-kselftest@vger.kernel.org>; Mon,  7 Dec 2026 07:51:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B66CC606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=EMq/GvP1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796629886;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Q8svqpqPr8bxHx1idxYow6cEjsqt26ul0as5Zm4CltA=;
	b=EMq/GvP1asWWNYpikRpE17U0E163EjxEIdxLNF5Al5iSs9GXoPtmfhapExo63c4+6rhcYl
	5VDH2po4JcasUKGmvruPgDE0TGf1TSWaakj0AvwBXKqf8BLBlN58pAxI3S6HvUPOGQ5wlH
	PLofIf05ct90XJVaSlHUgAkF4fz//30=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-595-rSP-9zDHOjWH37JFQZTiKQ-1; Mon,
 7 Dec 2026 07:51:21 +0000
X-MC-Unique: rSP-9zDHOjWH37JFQZTiKQ-1
X-Mimecast-MFC-AGG-ID: rSP-9zDHOjWH37JFQZTiKQ_1796629879
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 8F1A71955DC0;
	Mon,  7 Dec 2026 07:51:18 +0000 (UTC)
Received: from poros-thinkpadp16vgen1.redhat.corp (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 8AFF218011F0;
	Mon,  7 Dec 2026 07:51:12 +0000 (UTC)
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
Subject: Re: [PATCH net-next v6 02/14] selftests: dpll: add test library and device lifecycle tests
Date: Mon,  7 Dec 2026 08:51:00 +0100
Message-ID: <20261207075109.961071-1-poros@redhat.com>
In-Reply-To: <179631216428.3146.5011387728926987110@kernel.org>
References: <20261202153223.2725780-3-poros@redhat.com> <179631216428.3146.5011387728926987110@kernel.org>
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

Thank you for the review. On the record of the last created device you
are right. dpllsim_delete_device() left the name in
DPLLSIM_CREATED_NAME, so the cleanup handler of a script could remove a
directory someone else had created under the name of a device the run
removed long before. In v7 the name is dropped once
dpllsim_delete_device() reports the device deleted, whether it removed
it or found it gone already. That also covers the early returns of
dpllsim_create_device(), there is no name of a removed device left for
them to keep. A device that could not be removed keeps its name, so
that the cleanup handler tries again.

On the run directory v7 takes both of your suggestions. An existing
directory that is a symlink or belongs to another user is refused, and
so is a symlink in place of the lock file, the script skips. The lock
file is opened for appending, so nothing is truncated should the name
lead elsewhere.

The header of the stress script no longer points at descriptions the
tests do not have.

