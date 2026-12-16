Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797420012;
	b=nz8YrcZQS6jjnvYe5XyL8A69zXt9kmA9SvnG4UqUVXtf/sCaGlMRqWv0ZA1z8AhT+6PG
	 j+n7p9crahzRSIfaPZUzh3usXWSLScFXO2WfN4TTzr3kt/xKk04F4shJA3dDWcltrMw/h
	 /wp0iznDJazI+R1DwVDkVAdSGGblJoIM0hrqkCAiTsq8zunG8vcMhVbdnskSfzs+ZNPZh
	 MucAg6iQzSPoT1hl2I9BQ0xKEkn1995oCqU8Jt0UORfrVz0icZohjsdYNTIyjBcr8aalx
	 O9VFHbw/wNeeXaPQiZndgHvjkOqjQ8bWYtSGZd7GlrBUMJ11PYwv/OYIkwO2todbm9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797420012;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:X-Scanned-By;
	bh=6aSlqEB21B4T62K8RGIVFTtolPqnn2GFEuMsWSaVdRs=;
	b=cdbZU9PFqjoJkBWMiXxl3Ww2dH7LQtIjSbI4sEPv+wIkTk2Gk83vSZY2OcQlXHqPLR9H
	 4X8jNV2kiNiiymBnsvYyWm1r5yH/0HIeU+kFrrbChwkjvk3ZyLeHSErzTf+boYyWfTMRM
	 3ZaQS9MyPmBS+Z1yPVftgVr4tRUg2q3F8yWjiaNop75gz8XifPtWlQis7bfo2sE2cmhT2
	 PMYM8VDVA32ooBKdbomgHA0EcQ2LBdHe3vZg2Dd/+tcGv1frRqH7Rkjh83SZJ/9Wl5X1l
	 LJw7ZF6UUWmMmOwBwU8Rme7TF4mdo0/XlFBic7QrAVrDNBrkCCEVEZeMyriGl5Tuyow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="XHpRw/Ph";
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBD96606A324
	for <linux-kselftest@vger.kernel.org>; Wed, 16 Dec 2026 11:20:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CBD96606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=XHpRw/Ph
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797420009;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
	bh=6aSlqEB21B4T62K8RGIVFTtolPqnn2GFEuMsWSaVdRs=;
	b=XHpRw/PhPBb3m05LWmn+ZvS7f9cAbahVFx7L48qFX6qjjorQVDFrFC4ZkbFxTNp20GOrQO
	uDnCIs7nFw98p8+X4i9OlG94Qh0J55EwgCj6IIEzBmmMvq2d2vumjKGrYBi83IVHc/WzlW
	ScJblTUmHDKpcxSKIjcVhQ6ztamKamQ=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-179-bBfFrpvON66zyCBHGpF3Kg-1; Wed,
 16 Dec 2026 11:20:04 +0000
X-MC-Unique: bBfFrpvON66zyCBHGpF3Kg-1
X-Mimecast-MFC-AGG-ID: bBfFrpvON66zyCBHGpF3Kg_1797420001
Received: from mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 8C44F1954B12;
	Wed, 16 Dec 2026 11:20:01 +0000 (UTC)
Received: from [100.91.101.41] (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 246FA436;
	Wed, 16 Dec 2026 11:19:55 +0000 (UTC)
Message-ID: <e9da059b-c047-45c0-8642-93965105f269@redhat.com>
Date: Wed, 16 Dec 2026 12:19:55 +0100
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
Subject: Re: [PATCH net-next v7 10/14] selftests: dpll: add pin frequency test
To: netdev-bot+sashiko@kernel.org, poros@redhat.com
Cc: netdev@vger.kernel.org, corbet@lwn.net, skhan@linuxfoundation.org,
 shuah@kernel.org, rdunlap@infradead.org, jani.nikula@intel.com,
 vadim.fedorenko@linux.dev, arkadiusz.kubalewski@intel.com, jiri@resnulli.us,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, linux-doc@vger.kernel.org,
 linux-kselftest@vger.kernel.org
References: <20261207120849.1074905-11-poros@redhat.com>
 <179686146207.3148.7786584475096319274@kernel.org>
Content-Language: en-US
From: Ivan Vecera <ivecera@redhat.com>
Autocrypt: addr=ivecera@redhat.com; keydata=
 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
In-Reply-To: <179686146207.3148.7786584475096319274@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Scanned-By: MIMEDefang 3.6 on 10.30.177.95

On 12/10/26 01:11, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found more severe
> issue(s) in other patches of this series. This mail is only an FYI, in case
> you want to address the nit picks below when you respin.
> 
> Low priority / nit picks for your consideration:
> 
> - [Low] test_pin_frequency_set_get (dpll_features.sh:597-603) implements
>    the commit message's claim that 'the pins of zl3073x are left alone…
> 
> Pre-existing issues:
> - [Medium] This problem wasn't introduced by this patch, but the zl3073x
>    driver reports a frequency set as successful when it programmed…
> 
> --
> 
> selftests: dpll: add pin frequency test
> 
> This adds test_pin_frequency_set_get() to dpll_features.sh. The test picks
> a supported frequency other than the current one for a spare input pin,
> sets it, reads it back and restores the original value. It skips pins of
> zl3073x and of built-in drivers, and it adds a dpll_pin_set_frequency()
> helper to dpll_lib.sh.
> 
>> diff --git a/tools/testing/selftests/drivers/dpll/dpll_features.sh b/tools/testing/selftests/drivers/dpll/dpll_features.sh
>> index bbfbd6305fdb9..c2d6b5e9428d7 100755
>> --- a/tools/testing/selftests/drivers/dpll/dpll_features.sh
>> +++ b/tools/testing/selftests/drivers/dpll/dpll_features.sh
> 
> [ ... ]
> 
>> @@ -570,6 +571,177 @@ test_pin_state_transitions()
>>   	log_test "DPLL pin state transitions"
>>   }
>>   
>> +test_pin_frequency_set_get()
>> +{
> 
> [ ... ]
> 
>> +	# zl3073x lists the current frequency of a reference whether or not
>> +	# it can program it back, and reports the restore of one it cannot
>> +	# as done, the pin would be left at the target with no way back.
>> +	# Nothing in the dump tells such a pin beforehand, so the pins of
>> +	# that driver are left alone, and those of a driver that is built
>> +	# in, which reports the module name kernel and cannot be told from
>> +	# it.
>> +	case "$DPLL_MODULE_NAME" in
>> +	zl3073x|kernel)
>> +		log_test_skip "DPLL pin frequency set/get" \
>> +		    "the driver may not restore the frequency"
>> +		return
>> +		;;
>> +	esac
> 
> [Severity: Low]
> Does this check look at the right module? DPLL_MODULE_NAME holds the
> module of the DPLL device under test, which comes from
> dpll_device_get_module "$DPLL_DEV_ID". The frequency set is not sent to
> that device's driver, though. It goes to the ops of the pin's owner:
> 
> dpll_pin_freq_set()
>      ref = dpll_pin_own_dpll_ref_first(pin);
> 
> drivers/dpll/dpll_core.c:dpll_pin_own_dpll_ref_first() {
> 	xa_for_each(&pin->dpll_refs, i, ref) {
> 		if (ref->dpll->module == pin->module &&
> 		    ref->dpll->clock_id == pin->clock_id)
> 			return ref;
> 	}
> }
> 
> PIN_TUNE_ID can be any spare input listed under the tested device, and
> that includes pins owned by another driver. ice already does this. It gets
> the external DPLL's fwnode pins (zl3073x on E825) with
> fwnode_dpll_pin_find() and registers them on its TSPLL and TXC DPLLs.
> 
> With such an ice device under test, DPLL_MODULE_NAME is "ice" and the
> exclusion does not fire. The target and restore writes would then reach
> zl3073x_dpll_input_pin_frequency_set(). The "kernel" case has the same
> mismatch.
> 
> Right now an unrelated check hides this. ice_dpll_tspll_in_ops and
> ice_dpll_txclk_ops have no prio_get, so pin_ranks_below_refs() returns 1
> and the test skips before it writes anything. A cross-registered zl3073x
> or built-in pin that does report a prio on the foreign device would still
> be retuned.
> 
> The pin dump includes the pin's own module-name. Could the check use that
> value, so it matches the commit message's statement that "The pins of
> zl3073x are left alone altogether"?
> 
>> +	pin_tune_spare "DPLL pin frequency set/get" || return
> 
> [ ... ]
> 
>> +	# A refused restore is taken like in the state test, the deferred
>> +	# one tries again. A driver may also report a restore as done
>> +	# without doing it, as zl3073x does for a frequency it cannot
>> +	# factorize back into a base and a multiplier, see above. The pin
>> +	# is left at the target then, which the readback reports and the
>> +	# interface cannot undo.
> 
> [Severity: Medium]
> This isn't a bug introduced by this patch, but the zl3073x behaviour
> described here looks like a driver regression. Should it be fixed in the
> driver rather than worked around in the test?
Yes, I will fix this on zl3073x side (in net) and in net-next I will extend
factorization to cover M/N accordingly.

Thanks,
Ivan

