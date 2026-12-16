Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797418500;
	b=A5zE7vmo830MVGFBOn8Z8nGbNNy3aj9B9t+bvBY5C1v6XoCh4M1b5gMTXl5tV0zkzt9v
	 X69Bou5vvrN6AopdeJOkGUSSVUX47njd+AuMDNhqC1ZXo8/1DjUFSlq3WQ7AnRtgjZvS5
	 i4a+WppGaG/+7A1OpoRxhMtjeJzz633WvtAI2/11aYUhNXFpoFxxOEtmbdQjQnBvUDXfK
	 pShxuLJiYZ8XMLVsL0+vSE5K/hZyjCxaZz73XHSpB4mKoL3kNBcHmKVwtC5MoQwPoTeEc
	 UJKTrRz8xyK0RdkDz054xJ66tbQHhb+/Kj/J0wqXIBKDUueccW4zy7GIajl2kO2tbJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797418500;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:X-Scanned-By;
	bh=1yig7iVWdMIhLF26myzuGoG9FTtwtYJA7nHGVujYOAE=;
	b=DubEcOlXPEQNb3zdH9mvUT/NtyBdo2L1p0rdl5e2vqZETDR+e482exlBFeNVTEVSlIPJ
	 ixqyd7QnD0FJ3RNxkeCaGbKBJ6mJI5oW2cZMVZVNimstR2ybBudQjuxJcpDeP5weQtG4G
	 E74p5k1pHdthgMCWzbkANPaB4OQJtNcJfwiTBNATNa6UK3+oOcJIZ+7BRt3twkDSqgqHu
	 puzk0iXb1Lj1oq+EPCVNwyFygygZ2priz1CbOc92cXxHInFVzjLBOAESHlazOBzxJVldM
	 lT40uu4tOh3Pno1BOYWtqAxCMouDqWJ+rV0zqoroJ8CcNWfkYUKqiSyQMA4OhaqMDYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=eZGQASaf;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BB23606A697
	for <linux-kselftest@vger.kernel.org>; Wed, 16 Dec 2026 10:55:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3BB23606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=eZGQASaf
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797418499;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
	bh=1yig7iVWdMIhLF26myzuGoG9FTtwtYJA7nHGVujYOAE=;
	b=eZGQASafnl5DiASj1Wz0fhL4pQG0j1z1woUv9W/8AdwVo57oPNxszkNMjLULiHMPo5CNXc
	NCzl1FLFl4u1gXjCbNsTXdgHtwSbfGNoIYWFcpAgX2TDvQhT0CH2qlXCtuKv9oY+5viF8d
	twGnKXOPENvrSCVzH72UDNfYNCQCwLE=
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-665-XAyyqijPMaKmx2oX-qs7kQ-1; Wed,
 16 Dec 2026 10:54:55 +0000
X-MC-Unique: XAyyqijPMaKmx2oX-qs7kQ-1
X-Mimecast-MFC-AGG-ID: XAyyqijPMaKmx2oX-qs7kQ_1797418493
Received: from mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.111])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id C0CE91956080;
	Wed, 16 Dec 2026 10:54:52 +0000 (UTC)
Received: from [100.91.101.41] (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id A357718001FD;
	Wed, 16 Dec 2026 10:54:47 +0000 (UTC)
Message-ID: <ba96603e-49f8-42e6-86cb-27dc5fb8a66c@redhat.com>
Date: Wed, 16 Dec 2026 11:54:46 +0100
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
Subject: Re: [PATCH net-next v7 03/14] dpll: dpllsim: Add configurable pins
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
 <20261207120849.1074905-4-poros@redhat.com>
Content-Language: en-US
From: Ivan Vecera <ivecera@redhat.com>
Autocrypt: addr=ivecera@redhat.com; keydata=
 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
In-Reply-To: <20261207120849.1074905-4-poros@redhat.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.111

On 12/7/26 13:08, Petr Oros wrote:
> Pins are the unit of most DPLL netlink interaction, so let a device
> instance carry a set of up to 128 of them. Each directory created under
> the pins/ group of an instance is one pin with type, frequency and
> direction attributes. The type takes gnss, int-oscillator, ext,
> synce-eth-port or mux, the names iproute2 prints for these pin types,
> the direction is input or output and the frequency must be one of the
> frequencies the driver advertises as supported for the type. The pin
> directory name becomes the board label of the pin, which gives userspace
> a stable handle to find a pin by. The attributes are writable only while
> the instance is not live and return EBUSY otherwise.
> 
> At live=1 the pins are ordered as created and each pin records its
> index in that order, which is the pin index it is registered under.
> Their frequencies are validated against the per type tables, a MUX pin
> configured as output is rejected since a MUX pin stands for an input
> selector, and all pin handles are obtained up front, so that a failure
> leaves nothing half visible. The device is registered first and the
> pins after it, so that every pin registration event reaches userspace
> with a valid device, and a failure unwinds exactly what was registered
> in reverse order. While the instance is live the pin items are held
> with configfs_depend_item_unlocked(), which makes rmdir of a pin fail
> with EBUSY until the instance is taken down. configfs calls make_item
> and drop_item under the subsystem mutex but links and unlinks the pin
> directory outside of it, so a live transition racing with a pin mkdir
> or rmdir can find a pin it cannot hold and fails with ENOENT then.
> 
> The pins register with the mandatory callbacks only, direction_get and
> state_on_dpll_get, plus frequency_get since the frequency is known from
> the configuration. The input and output ops tables are identical here
> and diverge when input pins gain their setters in the next patches. The
> state is always reported as disconnected for now, the settable pin
> features follow in separate patches.
> 
> Signed-off-by: Petr Oros <poros@redhat.com>
> ---
> v7:
> - say in the comment on the simulated pin state that dev->lock guards
>    it while the pin is registered, dpllsim_pin_reset() writes it without
>    the lock before that. The comment heads the fields the later patches
>    add as well
> 
> v6:
> - say in the comment on the pins array that it is valid from the pin
>    setup of a live transition to the end of its teardown
> - say in the documentation that the EBUSY of a structural attribute
>    is for a value it would otherwise accept
> - say in comments why the direction getter needs no lock and why
>    dropping a device group needs no undeploy of the pin depends
> - drop the Reviewed-by and the Acked-by, the comments changed since
>    they were given
> 
> v5:
> - name the pin types the simulator takes in the changelog, int-nco is
>    not among them
> - say in the documentation that the EINVAL of a failed live write does
>    not name the pin
> - say in the comment on deploy why the lock is taken by hand
> - drop the initial reference of the pins group when the device is
>    removed, with configfs_remove_default_groups() as fs/dlm does; the
>    group is freed with the device and needs no release, as
>    config_item_cleanup() calls one only for a type with item ops
> 
> v4:
> - document the limit of 128 pins, that pins cannot be added to a live
>    instance, the frequencies each pin type supports and the errors of
>    the live write
> - correct the comments on what the subsystem mutex covers, a live write
>    racing with a pin mkdir or rmdir fails with ENOENT
> 
> v6: https://lore.kernel.org/all/20261202153223.2725780-4-poros@redhat.com/
> v5: https://lore.kernel.org/all/20261125090522.3777494-4-poros@redhat.com/
> v4: https://lore.kernel.org/all/20261112130359.840795-4-poros@redhat.com/
> v3: https://lore.kernel.org/all/20261109093523.931201-4-poros@redhat.com/
> ---
>   Documentation/driver-api/dpllsim.rst |  61 +++++-
>   drivers/dpll/dpllsim/core.c          | 243 +++++++++++++++++++++-
>   drivers/dpll/dpllsim/dpll.c          | 288 ++++++++++++++++++++++++++-
>   drivers/dpll/dpllsim/dpllsim.h       |  38 ++++
>   4 files changed, 613 insertions(+), 17 deletions(-)
> LGTM...

Reviewed-by: Ivan Vecera <ivecera@redhat.com>

