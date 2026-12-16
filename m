Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797419256;
	b=F19t1Cpk+Sg5FFrfqEkUT01l7qOY79TFzUA/BPixeCy/rs+BUVnfmsgE56ajR7vtczEn
	 rUVUMu7FOsbCtYym9dRxSOUoQFiQjQwMfAO7ChSQFfqSNNNwdnnbOq9gJZ30qovRifcum
	 IvkzB20YHpoJex9/iv7IrIkGOCuUIcAMtnJrVIeMKPNvu++PMGb787RPFWxbXCvy8J4iB
	 f94innR3BgKPBcNocTWWNX9GvkogQbatSbTzUyJOzEadqy1VMv6jpEXP0ukX55fQnaYp+
	 0wqdQ132SRRkuAh1rKcj8sBw6nI+qNbAGzmgkRex8kEl0rSiZWdxxO/3T8HqHgXuByg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797419256;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:X-Scanned-By;
	bh=V92x921ykxLp1/dW1EU/fpuPTEZ/qkUY9U2nw9zi6Y4=;
	b=zkUZMPenLAaIRnlCRs6FsJ7NWicKjybQY2JzajrNaZwUjQYPjNxKxBy1c+m/TNIjMp+G
	 6NT872f0cXcTC+Z3AbVGUYUYfRaagnlp2qc31rXlxy4ycF201z3jeJ7NkNXBepuZFHKZS
	 dFDvsuq1vg3ARPSCgwvkks0cd69sQiOFl8oeoaMAbWFB/dI5/6uvSH7e1dLIaBX0m90y2
	 c3iPUXHE8LVwyIGUhaeG3lczfVfR78lxIDrLOimOhL+pSuM+PVgTwKnZfRLXfqISkU10h
	 6BErexXBPwxmTOzmfw8snd4beMyRVBxaFFmqW8sPrBNWFlLajDb+wY+xnJArXnIrK/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=eZG+Re2w;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE124606A31F
	for <linux-kselftest@vger.kernel.org>; Wed, 16 Dec 2026 11:07:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE124606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=eZG+Re2w
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797419255;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
	bh=V92x921ykxLp1/dW1EU/fpuPTEZ/qkUY9U2nw9zi6Y4=;
	b=eZG+Re2w1TLwofxoPPWlXhrExyoBzd0IagvvonJV8vjdELgOEEctg8tjWQ37VZbj/tXAO2
	yeOMfgo0ESDDuH3wjfbU8oGkkWRbp0hXLRqnROo29NwkkzdeyGn/fqLLtDsJGPfbUIgtt4
	8sh74OUYlkUdnuNj0zLuBH+7objjh6s=
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-128--UZFrMnEN0CE9r_4iXeDvg-1; Wed,
 16 Dec 2026 11:07:30 +0000
X-MC-Unique: -UZFrMnEN0CE9r_4iXeDvg-1
X-Mimecast-MFC-AGG-ID: -UZFrMnEN0CE9r_4iXeDvg_1797419248
Received: from mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 1F46E19560A2;
	Wed, 16 Dec 2026 11:07:28 +0000 (UTC)
Received: from [100.91.101.41] (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 07BDF421;
	Wed, 16 Dec 2026 11:07:23 +0000 (UTC)
Message-ID: <3a12176b-8580-45bf-bb5b-6f0c79ebb9b8@redhat.com>
Date: Wed, 16 Dec 2026 12:07:22 +0100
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
Subject: Re: [PATCH net-next v7 01/14] dpll: dpllsim: Add simulated DPLL
 device driver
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
 <20261207120849.1074905-2-poros@redhat.com>
Content-Language: en-US
From: Ivan Vecera <ivecera@redhat.com>
Autocrypt: addr=ivecera@redhat.com; keydata=
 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
In-Reply-To: <20261207120849.1074905-2-poros@redhat.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Scanned-By: MIMEDefang 3.6 on 10.30.177.95

On 12/7/26 13:08, Petr Oros wrote:
> Add dpllsim, a driver providing simulated DPLL devices for testing the
> DPLL subsystem and its userspace tooling without real hardware, in the
> same spirit as netdevsim for network devices. The DPLL core identifies
> a device by clock ID, index and module only, so the driver needs no bus
> and no struct device at all.
> 
> Instances are created and configured at runtime through configfs,
> following the gpio-sim precedent for objects that userspace creates on
> demand. Creating a directory under /sys/kernel/config/dpllsim/ allocates
> an instance, its clock_id attribute selects the clock ID, writing 1 to
> live registers the DPLL device with the core and writing 0 unregisters
> it again. Removing the directory tears a live instance down implicitly.
> Keeping registration separate from creation lets a test register and
> unregister the same device repeatedly, which is where the core bugs the
> driver is meant to catch tend to live, and it allows the structural
> attributes to be refused with EBUSY while the device is visible to
> userspace.
> 
> Reading live reports whether the live transition of the device
> succeeded, it turns 1 only once the whole transition completed and 0
> again as the first step of the teardown, the DPLL core has the device
> registered a moment longer on either side. The configuration is frozen
> earlier, from the moment the transition obtains the device handle, so
> that a configuration write racing with the transition is refused rather
> than lost. The clock ID cannot race yet, its store takes the mutex of
> the transition, the pin attributes of the following patches can.
> 
> The device registers as a PPS type DPLL with the two mandatory callbacks
> only. mode_get reports automatic mode and lock_status_get reports
> unlocked with no error. Pins come with the following patches and the
> simulation of lock acquisition with a later series.
> 
> Document the configfs layout under Documentation/driver-api and add a
> MAINTAINERS entry.
> 
> Signed-off-by: Petr Oros <poros@redhat.com>
> ---
> v7:
> - no changes
> 
> v6:
> - say in the comments on the registered flag and on dpllsim_dev_live()
>    that they cover the completed live transition, the DPLL core has the
>    device registered a moment longer on either side of it
> - say in the documentation that the structural attributes are refused
>    from the start of a live transition, and that the clock id is checked
>    against the other instances only
> - drop the Reviewed-by and the Acked-by, the comments and the
>    documentation changed since they were given
> 
> v5:
> - drop "arbitrary pin topologies" from the Kconfig help, the pins come
>    with the following patches and are a flat list
> - document the errors of a live write with a zero or an already used
>    clock ID
> - say in the changelog that the early freeze matters for the pin
>    attributes of the following patches, the clock ID cannot race
> - say in a comment why deploy takes the lock by hand, its unwind uses
>    goto
> - say on the prototypes of deploy and undeploy that the callers hold
>    the subsystem mutex
> - keep MODULE_LICENSE("GPL") next to the GPL-2.0-only SPDX tags,
>    include/linux/module.h says that "GPL" states GPL v2 and not whether
>    only or later, checkpatch prefers it to "GPL v2", zl3073x does the
>    same
> - keep the lock status error of the unlocked device at NONE and say so
>    in a comment, the uAPI documents NONE as no error and netlink reports
>    it as lock-status-error none, as mlx5 does when nothing failed
> 
> v4:
> - drop the claim that configfs implies no stable ABI from the
>    changelog, no code change
> 
> v6: https://lore.kernel.org/all/20261202153223.2725780-2-poros@redhat.com/
> v5: https://lore.kernel.org/all/20261125090522.3777494-2-poros@redhat.com/
> v4: https://lore.kernel.org/all/20261112130359.840795-2-poros@redhat.com/
> v3: https://lore.kernel.org/all/20261109093523.931201-2-poros@redhat.com/
> ---
>   Documentation/driver-api/dpllsim.rst |  47 ++++++
>   Documentation/driver-api/index.rst   |   1 +
>   MAINTAINERS                          |   7 +
>   drivers/dpll/Kconfig                 |   1 +
>   drivers/dpll/Makefile                |   1 +
>   drivers/dpll/dpllsim/Kconfig         |  16 ++
>   drivers/dpll/dpllsim/Makefile        |   4 +
>   drivers/dpll/dpllsim/core.c          | 222 +++++++++++++++++++++++++++
>   drivers/dpll/dpllsim/dpll.c          |  89 +++++++++++
>   drivers/dpll/dpllsim/dpllsim.h       |  61 ++++++++
>   10 files changed, 449 insertions(+)
>   create mode 100644 Documentation/driver-api/dpllsim.rst
>   create mode 100644 drivers/dpll/dpllsim/Kconfig
>   create mode 100644 drivers/dpll/dpllsim/Makefile
>   create mode 100644 drivers/dpll/dpllsim/core.c
>   create mode 100644 drivers/dpll/dpllsim/dpll.c
>   create mode 100644 drivers/dpll/dpllsim/dpllsim.h
> 
Reviewed-by: Ivan Vecera <ivecera@redhat.com>

