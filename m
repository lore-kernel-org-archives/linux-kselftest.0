Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796629895;
	b=ZNwqzPKikyrjWD7hBsrtstQHSKFcu+S0Fp1CjLmCg3H5awEdhdKWm9bEloEUqmBuYLkN
	 8CgfKGis0INsOY6vsJwH/907Th8sasOO+JxdhgbWPwRkpVYpo7ZBc5Qp1tRHaG5ZLko8j
	 Li37bhqipn4/5XutChq1pLqDTdgbP76sif1Q15KcFcd4TAgVkEtgdrOAY5tZUXxPLj+dG
	 0cQBhiNLRefJrMLQX2B5ci50YDzwvOQnrWuiqvitDjRvTqwyXzptUkND0rwABd45BZXvj
	 NqBcNgawXIm7d0J69eT4ruRRcQ+DnpstUcOp8bR11g5jIJQvbNi83knxCgMlBU+2HaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796629895;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=pH0C6TwCzkqHiM0QbGKH5tR9k5zlW7cx1ECSNQAMXVM=;
	b=lUWYdDBIbOPvXnLrCxN8bpuhVKFUubhZGbD7VztKPYYXvRYKoDuv2Oe44bZwuinVREtU
	 yai7IMhQp+ZClL8gPDX3adEeoJ+vQEXU+cPmooGT1ikz/tWDl1huC8uCbR8gQnnEoCBve
	 diNMFUcQMFbICPWq/j3VSHDNq/3YSMLDAw15RNogs5rlt538n+QuCMkCl5IM9BSgZdyjO
	 +y2nMC+ciJQv4RpJyS4yU3V/+Te5Zmsjp2Ym+bsNM4Hyxh4shdbJX9ROI5S5OEjgFa6/s
	 eXz6wP6f6nI206J2XOHkVyIR5VEBSLt+DK3jq9+eNguXEEvXDOP6Sxh9WIIzT/wn86g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=EZvKr1FH;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E33D606A333
	for <linux-kselftest@vger.kernel.org>; Mon,  7 Dec 2026 07:51:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E33D606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=EZvKr1FH
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796629894;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=pH0C6TwCzkqHiM0QbGKH5tR9k5zlW7cx1ECSNQAMXVM=;
	b=EZvKr1FHJcCpc/C7vETBduYBuartijRK/EI6sRJOCNI+LpJVvWsGnIKTHz4W0A6lV9isOS
	sTkqrkcLPiB73aa+TMEkDUJ3o4G+dOq/mdtEGXY18JBudGv7PHqdkHYevOts/sRtSgCp+4
	p2QEApZ6gbLQqeYzRwzackLKf15fS3c=
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-39-J0Xh4l6GMlu1_TII3RHsnw-1; Mon,
 7 Dec 2026 07:51:27 +0000
X-MC-Unique: J0Xh4l6GMlu1_TII3RHsnw-1
X-Mimecast-MFC-AGG-ID: J0Xh4l6GMlu1_TII3RHsnw_1796629884
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 3A62C1955BFE;
	Mon,  7 Dec 2026 07:51:24 +0000 (UTC)
Received: from poros-thinkpadp16vgen1.redhat.corp (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 089C318011F1;
	Mon,  7 Dec 2026 07:51:18 +0000 (UTC)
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
Subject: Re: [PATCH net-next v6 03/14] dpll: dpllsim: Add configurable pins
Date: Mon,  7 Dec 2026 08:51:01 +0100
Message-ID: <20261207075109.961071-2-poros@redhat.com>
In-Reply-To: <179631216590.3146.3449157327076348594@kernel.org>
References: <20261202153223.2725780-4-poros@redhat.com> <179631216590.3146.3449157327076348594@kernel.org>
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

Thank you for the review. You are right about the comment, and I agree
with the analysis that nothing races. In v7 the comment says that what
follows it is guarded by dev->lock while the pin is registered and that
dpllsim_pin_reset() writes it without the lock before that, when no
callback of the pin can run. The fields the later patches add follow
under the same comment, so it covers them as well.

