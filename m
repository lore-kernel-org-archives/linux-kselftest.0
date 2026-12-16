Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797419202;
	b=lg5/vUmW6q3qAc/LmzwrXRsqzDnK/8ZUP/vuJsH9r9nnvP9kTlVokPfNRQJCd0i2H1ax
	 tVxtY7LTjxK/B9kMCuLQGlHAssYsToXxPw7fz4eXe/li+3VL0mxYltav56l2MC9S3iHWm
	 1GtVBP+yEUCuf679Ylf+JFHWjkyWn8ZBop/GvHCIKMs4Z5phoeF7EiKbH3RFLuJhLcW+7
	 NgH4hoOyzVfymmcO9jY51gfKK364uVPwfs8C5VVRGPBC8MEaLV9T9bHeUI7SplixUIJ6Z
	 cR1o84CjYl+Gaso4QbBwpJiVXAy2VoaY4wOzS+Eg78tuTk0SjBTspgVyyJ/+kzWZ6rA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797419202;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:X-Scanned-By;
	bh=V9Kh9EHWLNt69G1+COJpqlZZibgpm2LidXCy9AZ6sq4=;
	b=UAihdg+viydvdRGlygB0ektzag8WBmESQseO23uBdJAleevgYd6fL+YDTIlcddRwu77h
	 2JsHHfl9+5n1RUG1NHLew8ooehd7vBIZOAgJSnB+oyDpk+zdoEKL2UI6Swhze5GW0rSdW
	 firWza3Ds2Rq+aVdKD9q1cFb63aukEvlqjxl5paJIQsTC/6uFaabSTrbCMoor7yWRVbjS
	 ptWIUD6bAXjsIqju1msuxBic9z+y0tFGQ6yIJT6Z//TWCrwcy1T9pHdoU8HfZEgKrMJVh
	 sNko58UG/N3HIgBz9YD62QsXM7i6vXR+AH6sW/YXXEGdcVem0Piech/pVKCTzy3qvZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=VV7FQ4AV;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76928606A32E
	for <linux-kselftest@vger.kernel.org>; Wed, 16 Dec 2026 11:06:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76928606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=VV7FQ4AV
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797419200;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
	bh=V9Kh9EHWLNt69G1+COJpqlZZibgpm2LidXCy9AZ6sq4=;
	b=VV7FQ4AV/EELq6d50oM/ERbhKoaTG5H8ISZb3KvC/YddQMSQksgxIVdi4rDiLRFUSlkPcd
	c5vnUsYfJlJwYLcHSciDWumczlQtkmak+43+D65U2EeuRRLvzCHy431xcc+df3QvieUc5N
	VTnhJBs4F700wR2Y6dQ3qoZ7iwjxqIw=
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-509-oSCX8tjbObicFW_4fBEW9A-1; Wed,
 16 Dec 2026 11:06:34 +0000
X-MC-Unique: oSCX8tjbObicFW_4fBEW9A-1
X-Mimecast-MFC-AGG-ID: oSCX8tjbObicFW_4fBEW9A_1797419192
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 4342B1800355;
	Wed, 16 Dec 2026 11:06:31 +0000 (UTC)
Received: from [100.91.101.41] (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 4BE57180034C;
	Wed, 16 Dec 2026 11:06:25 +0000 (UTC)
Message-ID: <7a7a1c18-d44f-4dc4-9fec-274d79471aca@redhat.com>
Date: Wed, 16 Dec 2026 12:06:24 +0100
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
Subject: Re: [PATCH net-next v7 04/14] selftests: dpll: add pin enumeration
 and property tests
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
 <20261207120849.1074905-5-poros@redhat.com>
Content-Language: en-US
From: Ivan Vecera <ivecera@redhat.com>
Autocrypt: addr=ivecera@redhat.com; keydata=
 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
In-Reply-To: <20261207120849.1074905-5-poros@redhat.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.93

On 12/7/26 13:08, Petr Oros wrote:
> Extend the library with pin queries. Pins of a device are collected from
> the full pin dump with jq, since the device filter of "pin show" is
> spelled differently before and after iproute2 7.1, and the fields that
> live in the parent-device nest are read through a helper that selects
> the nest of the device under test. The helpers that work on the full
> dump normalize its shape the same way the id-based ones do, so that a
> tool printing a flat object instead of the dump wrapper works with all
> of them. Like the device queries, every pin query runs the tool first
> and jq on what it printed, so that a query which fails returns an error
> instead of the empty output a missing attribute produces too. The
> prerequisite check now also requires a tool that knows "pin show", so
> that a tool too old for the pin queries is a skip up front rather than a
> failed query in every test. The dpllsim helpers gain dpllsim_add_pin,
> which creates a pin directory and writes its type, frequency and
> direction, and the standard device grows a GNSS input, an external input
> and an external output.
> 
> The helpers that print a list of pin ids are read through
> dpll_pin_ids_read, which keeps their status where a process
> substitution or a pipeline would drop it, so that a pin dump that fails
> is reported as a failure rather than as a device without pins.
> 
> dpll_basic.sh checks that the enumeration yields a numeric id for every
> pin of the device, the ids are taken from the dump as they are and jq
> prints null for a pin without one, that every pin has an id and a type
> and carries the direction in the parent-device nest, and that an input
> pin reports a valid state. The property test does not go on to query
> pins by an id that is not one, and reports a pin it cannot query at all
> as one failure rather than as one per attribute. The frequency is not
> required, a pin without a frequency callback does not report one. The
> device the script created has the standard pins, so an empty pin list or
> a missing input pin on it means a failed query or broken tooling rather
> than a pinless device. The library gains dpll_log_test_skip_or_fail for
> such conditions, which fails on the device the script created, recorded
> in DPLL_CREATED_DEVICE next to DPLL_DEV_ID, and skips on a device the
> user provided. The stress script creates its devices with a random set
> of pins of every type and both directions, MUX pins always as inputs,
> and the deploy cycle test adds the standard pin set through the helper
> the standard device uses.
> 
> Signed-off-by: Petr Oros <poros@redhat.com>
> ---
> v7:
> - no change of its own, the hunk of dpllsim_delete_device follows the
>    shape that function has since patch 2
> 
> v6:
> - narrow the comment above dpll_log_test_skip_or_fail to the pins,
>    attributes and capabilities the tests look at
> - dpll_pin_get_frequency is groundwork, the frequency test of patch 10
>    is its first caller
> - drop the Reviewed-by and the Acked-by, the comments changed since
>    they were given
> 
> v5:
> - say in the comment and in the changelog that a failed query returns
>    an error, it is not the status of the tool
> - correct what both say about the device filter of pin show, it is
>    spelled device up to iproute2 7.0 and parent-device from 7.1 on
> - add dpllsim_add_standard_pins, the standard device and the deploy
>    cycle test carried a copy of the layout each
> - say in the comment on the pin queries that the getters of the
>    parent-device nest take the device id first
> - say in the comment on the pin state check that a pin registered on
>    another pin is not among the pins found, it has no parent-device nest
> - track a stress device whose pins cannot be added and that cannot be
>    removed, see patch 2
> - loop over the further pins of a stress device without seq
> - name in the comments the check of dpll_cmd_pin_get_one() that gives a
>    pin registered on another pin parent-pin nests and no parent-device
>    nest, although dpll_pin_on_pin_register() adds it to the devices of
>    its parent
> 
> v4:
> - read the pin lists through dpll_pin_ids_read, which keeps the status
>    of the dump, so that a failed dump is a failure and not a device
>    without pins
> - correct the comment on pins without a parent-device nest
> 
> v3:
> - follow the move of the selftests to
>    tools/testing/selftests/drivers/dpll
> 
> v2:
> - quote the ksft_skip and ret expansions (netdev CI shellcheck)
> 
> v6: https://lore.kernel.org/all/20261202153223.2725780-5-poros@redhat.com/
> v5: https://lore.kernel.org/all/20261125090522.3777494-5-poros@redhat.com/
> v4: https://lore.kernel.org/all/20261112130359.840795-5-poros@redhat.com/
> v3: https://lore.kernel.org/all/20261109093523.931201-5-poros@redhat.com/
> v2: https://lore.kernel.org/all/20261105151852.1844305-5-poros@redhat.com/
> v1: https://lore.kernel.org/all/20261103093910.596225-5-poros@redhat.com/
> ---
>   .../selftests/drivers/dpll/dpll_basic.sh      | 169 +++++++++++++-
>   .../selftests/drivers/dpll/dpll_lib.sh        | 212 +++++++++++++++++-
>   .../selftests/drivers/dpll/dpll_stress.sh     |  48 +++-
>   3 files changed, 402 insertions(+), 27 deletions(-)
> 
Reviewed-by: Ivan Vecera <ivecera@redhat.com>

