Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797418462;
	b=kZ4a5O0JOh+jfIXZVaoWBZVOVOwDVXNjFjHY8VoG8sTFRb+rI8rt7EbOnRo6W81qtK/l
	 PV0AXeSW43X2bupcRrQGkQOmR4c879eWs5rO7A/6CmuJiYrXyn71TkDAm5Fgr4+ZbPZHt
	 JCEgG2GP3pk8e2csTM8+H8OhBjt9CvrlRZsq3k0cKEAdWUtRWi5tMidemDzeNas1mDkmc
	 RAANFdEO7+wrzpusuz7GMgc40cLquqODhXoZgUA61/V++6nCqQfZTJVSJWbAAYGaDncP8
	 rT4N9o/K72v8d7FSkUcLfIjEQrawowb1TMqXV+FzMm9LPy/ZmSLol5yQd/OCOWvdNdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797418462;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:X-Scanned-By;
	bh=4SacRyL+ELsbfXiOXS4khiYYdAq9GGPygttD+b0mU3k=;
	b=Sp6/YXtnscQY6pyxD4jdLQ65/Qrs4lZsVQ8N8v987KeM7zAMyqg9yB/zcUYQu+r+vqcH
	 6JeaHH5ys4t9ZYKZQc0LLK+KWD0OcUC1TlRGSj1RSHgt04l2QfksQrBmBAakY0ZLubVfa
	 Wq42ku5e3m/cPc69SF6PYLoJEQrxI6vDoJNxMY8vpjBpqyTsPyz6QsyWRoc5BKcMUfGWM
	 cJrNexYDMYMMklFwJf7rA1CLHaIwmarHQ2Wh3PwKFrsSj4J9tC6bwFcd6fCCnrpxVN+NJ
	 fEgcFb2811q7F8VYzJEiRdAhVcZPbv0jbdMXW5c+BOvLQenns80CUPCx7+yc4gvencA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="T/sg8J8V";
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E37F6606A686
	for <linux-kselftest@vger.kernel.org>; Wed, 16 Dec 2026 10:54:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E37F6606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=T/sg8J8V
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797418457;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
	bh=4SacRyL+ELsbfXiOXS4khiYYdAq9GGPygttD+b0mU3k=;
	b=T/sg8J8Vla56+dABE17R84zo5C+G1dEC8eLrYqmSg0EWmzhcL/6KgQ4gvGNuM6W/7F98mX
	x9oLc39MWknD3KFsAcI2T6NOnRuanB8K6ZGZ1TAhr1Eev71sagaTTz8sYf7vUmMoamLjL0
	TcnE2YUnv3F9Ls9w/01+y37MeqJ7Zls=
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-632-gsKiq7EhOtWtfdNk_EJo2g-1; Wed,
 16 Dec 2026 10:54:08 +0000
X-MC-Unique: gsKiq7EhOtWtfdNk_EJo2g-1
X-Mimecast-MFC-AGG-ID: gsKiq7EhOtWtfdNk_EJo2g_1797418439
Received: from mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.111])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 1DED01800351;
	Wed, 16 Dec 2026 10:53:59 +0000 (UTC)
Received: from [100.91.101.41] (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id B400E1800447;
	Wed, 16 Dec 2026 10:53:53 +0000 (UTC)
Message-ID: <00de570b-a087-4a6a-b2c0-140f2096b586@redhat.com>
Date: Wed, 16 Dec 2026 11:53:52 +0100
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
Subject: Re: [PATCH net-next v7 00/14] dpll: add a simulated DPLL device
 driver
To: Willem de Bruijn <willemb@google.com>, Petr Oros <poros@redhat.com>
Cc: netdev@vger.kernel.org, Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <skhan@linuxfoundation.org>, Shuah Khan <shuah@kernel.org>,
 Randy Dunlap <rdunlap@infradead.org>, Jani Nikula <jani.nikula@intel.com>,
 Vadim Fedorenko <vadim.fedorenko@linux.dev>,
 Arkadiusz Kubalewski <arkadiusz.kubalewski@intel.com>,
 Jiri Pirko <jiri@resnulli.us>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org
References: <20261207120849.1074905-1-poros@redhat.com>
 <willemb.22ba7af449c65@google.com>
 <20261215095452.3030986-5-poros@redhat.com>
 <willemb.29c24fa1ebc7f@google.com>
Content-Language: en-US
From: Ivan Vecera <ivecera@redhat.com>
Autocrypt: addr=ivecera@redhat.com; keydata=
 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
In-Reply-To: <willemb.29c24fa1ebc7f@google.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.111

On 12/16/26 02:32, Willem de Bruijn wrote:
> Petr Oros wrote:
>> On Mon, 14 Dec 2026 19:55:52 -0500, Willem de Bruijn wrote:
>>> Please address or rebut Sashiko's unanswered findings, in
>>> particular the High-severity built-in device collision in
>>> dpll_device_get() (patch 1/14), the THIS_MODULE dpll_priv type confusion
>>> (patch 7/14), and the configfs cleanup races in patches 2/14 and 13/14.
>>
>> They are answered now, each in reply to its review mail.
>>
>> The findings on patches 1 and 7 are one, two built-in drivers with the
>> same clock id share a dpll_device. I ran it and it does happen. It
>> comes from the key of the DPLL core though, and a clock id set by
>> userspace is in the tree already, zl3073x has a devlink parameter for
>> it. It needs root writing the clock id of another device on purpose. I
>> would leave the series as it is.
> 
> The only concern with this is that until now this requires two hardware
> devices, while this series opens it up to pure software. And with that
> no doubt to syzkaller reports.
> 
> LLM analysis:
>    Because dpllsim lets userspace pick any clock_id in configfs with zero
>    hardware—and Petr's follow-up adds a second built-in-capable driver
>    (netdevsim DPLL) that also takes userspace clock_ids—any built-in kernel
>    (monolithic builds, allyesconfig, syzbot) can hit this collision
>    trivially. Fixing dpll_core to match owners by KBUILD_MODNAME (which is
>    always distinct even when =y, e.g. "dpllsim" vs "zl3073x" vs "ice")
>    eliminates the bug across all DPLL drivers; adding depends on m to
>    DPLLSIM avoids it for dpllsim alone in one line.
>   
>    A 1-line change matching other in-tree test/stub drivers (I2C_STUB,
>    SPI_LOOPBACK_TEST, TEST_ASYNC_DRIVER_PROBE)
> 
> I'm not opposed to a small follow-up to avoid a full respin just for this.
> WDYT?
> 
>> The two in the selftests are windows I keep. On patch 2 the order the
>> review suggests has a window of its own, in which a signal leaves a
>> device of the run behind, I tried both orders. On patch 13 the removal
>> by name is there for a killed worker, which cannot report what it
>> created.
>>
>>> Has this series received feedback from DPLL maintainers yet?
>>
>> Yes. Jiri Pirko asked on v1 why configfs and not debugfs, and gave an
>> Acked-by for the set on v2 [1]. Ivan Vecera reviewed v2, v3 and v5, and
>> over those versions every patch got his Reviewed-by. I dropped the tags
>> again from each patch that the AI review rounds changed afterwards, so
>> v7 carries only his Reviewed-by on patches 5, 7 and 9. Vadim and
>> Arkadiusz have not commented so far.
> 
> DPLL maintainers: since we're not at v7, a re-review would be
> valuable.

Will do it... although I'm only official reviewer (not maintainer).

Ivan

