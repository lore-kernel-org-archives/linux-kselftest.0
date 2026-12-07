Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796629898;
	b=GD1Knb42XrSWRjvj3Cuqnkq+K2a57/L2r7ZFDDoGSMx5wPk6kQ2qR5f7/Zxvfffr4THW
	 484Bhq1XlxspGvVbLuKrcVzbvK9aMd6w39Nu9CiaFjrbENo5Ew0LEAmj3JIRW1n9iaokl
	 v+wJ7mdNfePzTBHl90KmZGl0/de84tHMi5A8ZXsvE2iZFI3VKUxdFsEBK6x1PKFwN98Hy
	 koc6vFaVEtrh1CFk7Ds5UPSNuIhYkIVwzOBKCvUAEeVt6zjfnR0ct2TLgtaOc7arkL9mJ
	 St5Chua8zxKwCJEKQgMZHhAHWtgFQa1tSx3ppYabVn70goSTdaeI4EwRsCT6u3cKD/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796629898;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=CIBPK2X05GrC2DHYHLlFVYIIN2a6W5x2nmU7tvVoejc=;
	b=sNZL5VolW1KUThOPpmw3z8cRxYcQyjqFDpPhALjotV+M2Dt48p1zcwI+jdxohRmpSzyX
	 b3paTODwz0d9KhxbrVy+Ns0YD1KBbuETZLEBrtilvR2SeIvAUfS1hLCktj7ut4WO/dETk
	 36n/1KQL+o25MOgBQShvX+Szkmtc6ozIQIm4gHYKtf3fx3fHake7NvAgeXW7SMo0Z0ioO
	 yq7x6Vph0yLmVLR1SL+xfJHB94/VE5W7HhC2slKXfjeRIRhLseV138bETwfzh+bYT1ii5
	 6b52uWq0GAvGqGaxSQ+ncoLVy+4B6YVVvVC3Wwi/h2p1ZVyiE2E43VY84OspMFbAfRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=cCVuJPPX;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C2DA606A322
	for <linux-kselftest@vger.kernel.org>; Mon,  7 Dec 2026 07:51:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C2DA606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=cCVuJPPX
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796629897;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=CIBPK2X05GrC2DHYHLlFVYIIN2a6W5x2nmU7tvVoejc=;
	b=cCVuJPPXpEVUTdRvHbFa4/QJD3knya9SMlJECy/QTMlhbbcitU5RX9r/tu9wNR/Cp9314Y
	uBZ5zjlfNsUpRHY1aj3diAK4lWr3wh722No9spQSPUWyw4TmCEvOl2AMOsa2miFEVLU7eg
	DUvLlFFw00BocwEg5y3LHWpaZfGi278=
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-278-ag85SV2BOa6RREtFEIH6Hw-1; Mon,
 7 Dec 2026 07:51:32 +0000
X-MC-Unique: ag85SV2BOa6RREtFEIH6Hw-1
X-Mimecast-MFC-AGG-ID: ag85SV2BOa6RREtFEIH6Hw_1796629890
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 7DD741802512;
	Mon,  7 Dec 2026 07:51:29 +0000 (UTC)
Received: from poros-thinkpadp16vgen1.redhat.corp (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 9775018011F0;
	Mon,  7 Dec 2026 07:51:24 +0000 (UTC)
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
Subject: Re: [PATCH net-next v6 06/14] selftests: dpll: add pin state tests
Date: Mon,  7 Dec 2026 08:51:02 +0100
Message-ID: <20261207075109.961071-3-poros@redhat.com>
In-Reply-To: <179631216737.3146.9610878079136648096@kernel.org>
References: <20261202153223.2725780-7-poros@redhat.com> <179631216737.3146.9610878079136648096@kernel.org>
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

Thank you for the review. The ice side is as you describe it. Offering
U.FL2 sets ICE_SMA2_DIR_EN, withdrawing it again does not clear the bit,
SMA2 is left as an output or inactive, and ice notifies the change of
the peer pin. The comments were wrong to say that the interface does not
show this. What the interface lacks is an attribute that names the pins
sharing an input, so the test cannot leave such a pin out before it
touches it.

v7 adds the comparison you suggest. Before its first set the state test
records the direction of every other pin of the devices the pin is
registered on, and whether that pin is disconnected there, and it
compares after the restore, or before it ends early on a refused set or
restore. A pin that differs fails the test and is named in the message.
A selectable pin and a connected one read the same in the comparison,
the automatic selection moves a pin between the two by itself. The test
still cannot put the partner back, nothing in the interface tells what
would, so the header keeps the warning not to point the script at a
device that must not be disturbed.

On the E810-T here the test picks CVL-SDP20 and the comparison covers
SMA1, SMA2, U.FL1 and U.FL2 on both devices, they come out unchanged.

