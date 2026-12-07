Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796629903;
	b=WpO1da2wbXK94yWpGdOHn3+Rcj6DP3gVeXFs8btaZxLzMNQQ1pqHQPZ7aJh1RecCx3uR
	 uPafas98kQ0rZdcO7jHRgRnED1FwBR7Innh22+MpY9V4RQs07+Nr/OQtfM+ZBmAcCXXnx
	 B+RGVRIVTFEoILE0gNY0JLEqZ0HSJdSPmq1yvmXzi3KjPADOu8lI0zsmdgDG9xHz+bF4M
	 e6sfXiIkl+sMSHByQPMGfVXJVJemxy8BKXiIqV3R4lVdwHunAQ/ffb/Sn9NMY8kZheKOy
	 2+Ui3e1rWQxFRGoamxyLGa/pIO42qGFxMT0gHn9vGcm30S92w2zxv+hZT9uPk5wBs9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796629903;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=NiE/qwSx11nO1BTrWvukgPaUQ8wj02VA2/FNvKXSAJU=;
	b=mjPqGrhCygTgqB408yE1//0rUni9X4yQ5xlIk7Sory5ttSBk5NBDE1jhqFmD6n9IlTc2
	 XYlpugeCPveW6kQHHIRUc473RVIwNcL0DDIVSP74mzq7LPMi940VxVwKV6DSQA6rhmJmG
	 Ytn6vh6yeYmOD9pKDXeyhW2X2wFFowJ+mJP6Oc9SGLx4k6nUM6ga9wJ8JhhJ5osH72VMz
	 PCaZ/IZfGhtbkT7P2/i3LBmBglNBk1PSScayn38el9YAdyPGYX7u5XLrDmQzGBVitRTKt
	 uBoWoPAZPZ43/Zah2zS6CD2zb2DzMj8EHRogfvdjCJMB48/nzjpBPDdGm/a7uIw3+Zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="O2kqH/qI";
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3ABBC606A326
	for <linux-kselftest@vger.kernel.org>; Mon,  7 Dec 2026 07:51:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3ABBC606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=O2kqH/qI
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796629903;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=NiE/qwSx11nO1BTrWvukgPaUQ8wj02VA2/FNvKXSAJU=;
	b=O2kqH/qIH8LGw1Xq4nAY+ehIIz44R/k46tUoeKoS3AtL8TKMuSvUMe+T16lc3DmncUI/De
	XdyvFkCsvk8XeHfvIkBOG6bQzJ7t93huP6O5FfK3eT3Pk1yrE1F8nq4xAv/p9r47oePSYb
	57LauwgvALLED18S0TFBQwOtwVkWRvg=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-480-E0yBmVj3NiutdFIk6muotg-1; Mon,
 7 Dec 2026 07:51:37 +0000
X-MC-Unique: E0yBmVj3NiutdFIk6muotg-1
X-Mimecast-MFC-AGG-ID: E0yBmVj3NiutdFIk6muotg_1796629895
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id CFC4119541B7;
	Mon,  7 Dec 2026 07:51:34 +0000 (UTC)
Received: from poros-thinkpadp16vgen1.redhat.corp (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id E084218011EC;
	Mon,  7 Dec 2026 07:51:29 +0000 (UTC)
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
Subject: Re: [PATCH net-next v6 08/14] selftests: dpll: add pin priority test
Date: Mon,  7 Dec 2026 08:51:03 +0100
Message-ID: <20261207075109.961071-4-poros@redhat.com>
In-Reply-To: <179631216883.3146.15028486024263668485@kernel.org>
References: <20261202153223.2725780-9-poros@redhat.com> <179631216883.3146.15028486024263668485@kernel.org>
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

Thank you for the review. Agreed, nothing compared the priority the
layout configures with the one netlink reports, the test only needed a
number to start from. v7 adds the check, by the label of the pin rather
than by the value 1, so that it does not hang on which pin the script
picks. On the device the script created the priority found has to be the
one the standard layout configures for that pin, and the layout and the
test take it from the same helper. A simulator patched to lose the
configured priority on its way to netlink passes the v6 test and fails
the v7 one.

