Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797419799;
	b=MuOYFqXskQWib6SOInGXL7DW3C9ssbhTUVCkyHxtPOhsAYVauQZtHeK6bVbLpGz/2dxo
	 mRpBDRF9uainUXSj+6ujWrmRfi+FaRLIOV1GNbCxJr/wFzdUp5BIziuSG7F5izHznZeL4
	 J3BfvvBg6D48d7gVKb5LVFjehHpGXrY49mI3eiqB4Jkjwf/0bDmRYsMLmp1Bpw+RBnjNS
	 5qtuhxk6n2AwmXm3bh1hOgARSVYPnjiBVKh2jYs1CQ3BnokfeWwOCEoXZmNR7zJze/JpV
	 vzRXvv+jquDMLTfOTVtYX0zQeLxPwmQTrgKzzW3SRs275vVEkSZwzQNuD2jdcQZNipQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797419799;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:X-Scanned-By;
	bh=HzSXzBQCqczt4mbncc5wBbFK5tCO8Ry49VzGEVICnrI=;
	b=15iXZe4PShrtmlxpOrHJWJzHnW96an+dodqAUMwnUPJRm6mhUKLbcMGeXxno5/6j+iHk
	 ECTAF6iNA/JfySqaCV2YP0wZzzUKxpgIFmKpq51qZXHoeDiWYRxNrNQMEjLj6aH0tnL21
	 DavaaOGoh7eT3/juLWpiEFne8kdFXbUlulvwXzXxgAoPtEjLhC/DXSKpi2lKW6ozjL9gU
	 dyuFvCbfotdgGzUEx27sfJB8U2MhDSNVmFOMMS0n/0FxvBwCq1O9jdT6dsTivxMEvcMzQ
	 yGwRl1q7RfH6w102YAPRgE8WySJtU/CMFBz0U2AtM4Vnd2o2szhd4eROS2oddzsrS2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=CtSQSi2G;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C86D4606A69E
	for <linux-kselftest@vger.kernel.org>; Wed, 16 Dec 2026 11:16:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C86D4606A69E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=CtSQSi2G
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797419797;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
	bh=HzSXzBQCqczt4mbncc5wBbFK5tCO8Ry49VzGEVICnrI=;
	b=CtSQSi2GZwB1LtpgzXU1D4t978MGdoqL/kFZZRiIrqPu9MFhdqE/QBxVgGUhFxfhojuGpt
	0BgyNZXzsfhwFb/H6wylO+9JPMoSeZyRG/NPZ9jKloDxUm+vRif/YlXgznogcPTA0TWeqj
	fZFXTlgZBiSHc7WIpZtY5fITITvWqmI=
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-443-3T3rnOV4P8u7rLFP2AF7TQ-1; Wed,
 16 Dec 2026 11:16:31 +0000
X-MC-Unique: 3T3rnOV4P8u7rLFP2AF7TQ-1
X-Mimecast-MFC-AGG-ID: 3T3rnOV4P8u7rLFP2AF7TQ_1797419789
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id E794118003FD;
	Wed, 16 Dec 2026 11:16:28 +0000 (UTC)
Received: from [100.91.101.41] (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 84F801956086;
	Wed, 16 Dec 2026 11:16:24 +0000 (UTC)
Message-ID: <13d516fc-e7b5-4082-90d6-0bcbef9d5e88@redhat.com>
Date: Wed, 16 Dec 2026 12:16:23 +0100
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net-next v7 11/14] dpll: dpllsim: Add support to adjust
 phase
To: Petr Oros <poros@redhat.com>, netdev@vger.kernel.org
Cc: Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Shuah Khan <shuah@kernel.org>, Randy Dunlap <rdunlap@infradead.org>,
 Jani Nikula <jani.nikula@intel.com>,
 Vadim Fedorenko <vadim.fedorenko@linux.dev>,
 Arkadiusz Kubalewski <arkadiusz.kubalewski@intel.com>,
 Jiri Pirko <jiri@resnulli.us>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org
References: <20261207120849.1074905-1-poros@redhat.com>
 <20261207120849.1074905-12-poros@redhat.com>
Content-Language: en-US
From: Ivan Vecera <ivecera@redhat.com>
Autocrypt: addr=ivecera@redhat.com; keydata=
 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
In-Reply-To: <20261207120849.1074905-12-poros@redhat.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.17

On 12/7/26 13:08, Petr Oros wrote:
> Add support to get and set the phase adjustment of input and output
> pins. The pins advertise a granularity of 100 ps and a symmetric range
> whose ends are the largest multiples of the granularity that fit a
> 32-bit signed value, so that the advertised ends themselves are
> settable, the core validates the requested value against both and the
> driver stores it. The adjustment is reset to zero every time the device
> goes live, so that repeated deploy cycles start from a known state. It
> becomes the baseline of the simulated phase offset measurements once
> those exist. The documentation of the simulator describes the range, the
> granularity and the reset, and says that a pin state set over netlink is
> not kept across a live transition either.
> 
> Signed-off-by: Petr Oros <poros@redhat.com>
> ---
> v7:
> - no changes
> 
> v6:
> - drop the Reviewed-by and the Acked-by, the documentation and the
>    comments changed since they were given
> 
> v5:
> - describe the phase adjust range, its granularity and its reset in
>    the documentation, and that a pin state set over netlink is not
>    kept across a live transition either
> - give the phase adjust its own comment in the pin structure, it
>    starts from 0 and has no configured value
> - split the documentation sentence on values set over netlink, only an
>    input pin takes a state and neither the state nor a phase adjust has
>    a configfs attribute
> 
> v6: https://lore.kernel.org/all/20261202153223.2725780-12-poros@redhat.com/
> v5: https://lore.kernel.org/all/20261125090522.3777494-12-poros@redhat.com/
> v4: https://lore.kernel.org/all/20261112130359.840795-12-poros@redhat.com/
> v3: https://lore.kernel.org/all/20261109093523.931201-12-poros@redhat.com/
> v2: https://lore.kernel.org/all/20261105151852.1844305-12-poros@redhat.com/
> v1: https://lore.kernel.org/all/20261103093910.596225-12-poros@redhat.com/
> ---
>   Documentation/driver-api/dpllsim.rst | 13 ++++++---
>   drivers/dpll/dpllsim/dpll.c          | 40 ++++++++++++++++++++++++++++
>   drivers/dpll/dpllsim/dpllsim.h       |  2 ++
>   3 files changed, 51 insertions(+), 4 deletions(-)

Reviewed-by: Ivan Vecera <ivecera@redhat.com>

