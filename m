Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797419327;
	b=qGcW98LqVGLkwOqqzdqcH8wOp++ywih22Hpd014a2z+EG4pD7QvKtteoTPfd1SF9fnbQ
	 66/j+eaR3h3ymaobrfgiP/yIQ2j7gnvWdRvoItC12waOB6U8lxnmhCnKnYEaolCjzKrOK
	 3oypxsQCiw3tj3KJx+HNigKyCQwwac4bm7ZppUo75hEYtuT++q4Lymz2LoirTTTP7SpPV
	 i7khW5i1B6DuARzvIUBrpNVYZxb00d4EOl82loOcmywft5qWC9q+lrwPTJL1tjwUvvCrO
	 FnJgW9OHIeQE4TSnDsxUjOkMjaQhlHtusBenMNqmYCYzuQYmE7lbrfE+2dJ4UBVRh1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797419327;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:X-Scanned-By;
	bh=6TEWpEPs4RH3lBeDSlcJfZgTH8iv7XTyDr/wO2P1ffg=;
	b=CzjbsfmWs6wxypcIOD1maWJ5y4cxXVCzoERx79DziQV0LluWN5r3689r+rpz4tDxAzpM
	 VBdP7tzos+rBpSaHhr8cRjAGzUlxxicxEW1v9hVRj6haKeTd/nupFnFGmxqCEIRmKjmKo
	 hFvU00TLKlfDGy6Gz/N3IA3mtjKbaqIAfkzAhbti/4glW4g6AF6jNc1JoQzntwiwe0HrO
	 olH8Nh0pBn0DZNa1/iPVUR/mfneSaySV1OE8hjuBXien1PUoS65KtX1YbannEizVSMqS1
	 ixRp9ATwFI/BYc8r5YKiLdY7BnP3+70OmBz7rf6FGe/wpVCqD5BU4g5/dmAZNW3lqqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=hmHfzUdr;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 758A9606A326
	for <linux-kselftest@vger.kernel.org>; Wed, 16 Dec 2026 11:08:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 758A9606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=hmHfzUdr
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797419325;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
	bh=6TEWpEPs4RH3lBeDSlcJfZgTH8iv7XTyDr/wO2P1ffg=;
	b=hmHfzUdrIJ3pp6cRwdhLAF3fsH/Gv7yX14Mtjkk+BemV10KfODy/saE1zFQIhoL1iVl8xf
	kQWRI1wr6o5W7wZb7EqosZkBBrUlHDFd3hX5lt2awDv/eP64P1aDeJL/yD0lcg/eZf5xlT
	39WGyOJxHjCZjty3+nGbwcI01JFqtls=
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-217-8MxONTkDMZicydVHnvLe0A-1; Wed,
 16 Dec 2026 11:08:41 +0000
X-MC-Unique: 8MxONTkDMZicydVHnvLe0A-1
X-Mimecast-MFC-AGG-ID: 8MxONTkDMZicydVHnvLe0A_1797419319
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id E30A9195608B;
	Wed, 16 Dec 2026 11:08:38 +0000 (UTC)
Received: from [100.91.101.41] (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 08705180047A;
	Wed, 16 Dec 2026 11:08:33 +0000 (UTC)
Message-ID: <cf0af45d-5b45-4774-b1bf-27c301172afe@redhat.com>
Date: Wed, 16 Dec 2026 12:08:32 +0100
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
Subject: Re: [PATCH net-next v7 08/14] selftests: dpll: add pin priority test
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
 <20261207120849.1074905-9-poros@redhat.com>
Content-Language: en-US
From: Ivan Vecera <ivecera@redhat.com>
Autocrypt: addr=ivecera@redhat.com; keydata=
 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
In-Reply-To: <20261207120849.1074905-9-poros@redhat.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.93

On 12/7/26 13:08, Petr Oros wrote:
> Add a test that sets a new priority on an input pin, reads it back and
> restores the original value. The range of priorities a device accepts is
> not advertised over netlink, so the test tries the two values above the
> current one first, none above 255 though, ice hands the priority to its
> firmware as 8 bits and a larger value would turn into a small one that
> ranks high. A lower value ranks higher, and in automatic mode a
> selectable pin that outranks the reference takes over from it once its
> signal qualifies, so one below the current value and the small values 1
> and 7 are tried only when the selection does not consider the pin, in
> manual mode or when the pin is disconnected. A driver may still refuse
> all of the values for a constraint the interface does not tell, so that
> is a skip on a device provided by the user, with the reason the tool
> reported, and a failure on the device the script created, whose
> simulator accepts every value the test tries. The state and the
> operational state of the pin are read again before the values are tried,
> the selection may have taken it since the spare check. A current value
> the device does not take back could not be restored, so the test writes
> it back once before it touches the pin, which changes nothing, and ends
> there when that is refused. The test skips when the dpll tool lacks the
> prio keyword of pin set, and the restore is deferred right after that
> write so that an interrupted run restores the value too. A pin that does
> not advertise the priority-can-change capability or does not report a
> priority is a skip on a device provided by the user and a failure on the
> device the script created, whose input pins have both.
> 
> The dpllsim_add_pin helper gains an optional priority argument, which is
> written only when it is given, so that a pin without one keeps the
> default of the simulator. A priority is accepted for input pins only,
> so the callers pass one for those alone.
> 
> The standard device lays its inputs out as gnss0 with priority 0 and
> ext0 with priority 1, the plain input pin every stress device has gets
> priority 1 as well and its extra input pins get random ones. On the
> device the script created the test checks first that the pin reports the
> priority the layout configured.
> 
> Signed-off-by: Petr Oros <poros@redhat.com>
> ---
> v7:
> - on the device the script created compare the priority found with the
>    one the standard layout configures for the pin, by its label. A
>    priority lost on its way from configfs to netlink passed before
> - the layout takes its priorities from dpllsim_standard_pin_prio, which
>    the test asks as well, and the library gains a getter for the label
> 
> v6:
> - read the operational state of the pin in the re-check too, zl3073x
>    keeps reporting a taken reference as selectable, so the check sees a
>    pin the selection took since the spare check
> - validate the priority read back as a number, like the frequency and
>    the phase adjust tests do
> - the Reviewed-by given to v5 is not carried over, the test changed
> 
> v5:
> - try the values above the current priority first and the ones that
>    rank higher only when the pin is out of the selection, a selectable
>    pin that outranks the reference could take over from it
> - try no value above 255, ice truncates the priority to 8 bits and
>    256 would become 0, the highest one
> - fail when the device does not report its mode or the pin its state
> - check that the pin is still spare before the test, and fail when
>    its priority cannot be queried
> - correct the commit message on the candidates and on the priorities
>    of the stress devices
> - drop the claim about ice and 255 from the changelog and say that it
>    is the input pins of the created device that have a priority
> - name the reason the tool reported when the restore fails
> - report a value that cannot be read back as such, not as a wrong one
> - add the priorities in dpllsim_add_standard_pins, the one copy of the
>    standard layout now
> - say in the changelog that the plain input pin of the stress devices
>    gets priority 1
> - skip the deferred restore once the test restored the priority itself,
>    ice refuses any write while it resets and a refused repeat would fail
>    the run
> - leave the deferred restore out when nothing was changed, and take a
>    refused restore of the test like the state test does, a skip when
>    nothing failed before it, the deferred one tries again
> - count the pin as changed from before the set of the new value, see
>    patch 6
> - say why the last two candidates are 1 and 7, both lie in the 0 to 14
>    zl3073x accepts and one of them differs from the current value
> - skip the test when the state read before the candidates is neither
>    disconnected nor selectable, as the state test does, the selection
>    may have taken the pin since the spare check
> - the Reviewed-by and Acked-by of v4 are not carried over, the test
>    changed
> 
> v4:
> - write the current priority back before the pin is touched and end
>    the test when the device refuses it, the pin could not be restored
> - say that the simulator accepts every value the test tries, not every
>    priority, and drop "active reference" from the layout comment
> - tell a failed capability query from a missing capability and log a
>    deferred restore that fails
> 
> v3:
> - follow the move of the selftests to
>    tools/testing/selftests/drivers/dpll
> 
> v6: https://lore.kernel.org/all/20261202153223.2725780-9-poros@redhat.com/
> v5: https://lore.kernel.org/all/20261125090522.3777494-9-poros@redhat.com/
> v4: https://lore.kernel.org/all/20261112130359.840795-9-poros@redhat.com/
> v3: https://lore.kernel.org/all/20261109093523.931201-9-poros@redhat.com/
> v2: https://lore.kernel.org/all/20261105151852.1844305-9-poros@redhat.com/
> v1: https://lore.kernel.org/all/20261103093910.596225-9-poros@redhat.com/
> ---
>   .../selftests/drivers/dpll/dpll_features.sh   | 170 ++++++++++++++++++
>   .../selftests/drivers/dpll/dpll_lib.sh        |  53 +++++-
>   .../selftests/drivers/dpll/dpll_stress.sh     |  11 +-
>   3 files changed, 224 insertions(+), 10 deletions(-)
Reviewed-by: Ivan Vecera <ivecera@redhat.com>

